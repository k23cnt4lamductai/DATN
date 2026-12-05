/* Trang quản trị Tài Bakery:
   1) nút đổi giao diện sáng / tối (nhớ lựa chọn trong trình duyệt)
   2) nút bấm nhanh gửi yêu cầu POST (đổi trạng thái đơn hàng...)
   3) việt hóa vài chữ tiếng Anh còn sót của giao diện */
(function () {
    "use strict";
    var KEY = "bn-admin-theme";

    /* ---------- 0. Nhớ trạng thái menu bên cạnh (thu gọn / mở) khi chuyển trang ---------- */
    var SIDEBAR_KEY = "bn-sidebar";
    var userToggledSidebar = false;

    function isDesktop() { return window.innerWidth >= 992; }

    function applySidebar() {
        if (userToggledSidebar || !isDesktop() || !document.body) { return; }
        var state = null;
        try { state = localStorage.getItem(SIDEBAR_KEY); } catch (e) { return; }
        if (state === "collapsed" || state === "open") {
            document.body.classList.add("bn-no-anim");            // tắt hiệu ứng trượt khi vừa tải trang
            document.body.classList.toggle("sidebar-collapse", state === "collapsed");
            setTimeout(function () { document.body.classList.remove("bn-no-anim"); }, 1500);   // chốt an toàn
        }
    }

    function saveSidebar() {
        if (!isDesktop() || !document.body) { return; }
        try {
            localStorage.setItem(SIDEBAR_KEY, document.body.classList.contains("sidebar-collapse") ? "collapsed" : "open");
        } catch (e) {}
    }

    function initSidebarMemory() {
        applySidebar();
        setTimeout(applySidebar, 300);                            // phòng khi thư viện giao diện đặt lại trạng thái muộn
        function endNoAnim() {
            setTimeout(function () { document.body.classList.remove("bn-no-anim"); }, 150);
        }
        if (document.readyState === "complete") {
            endNoAnim();
        } else {
            window.addEventListener("load", function () { applySidebar(); endNoAnim(); });
        }
        document.addEventListener("click", function (e) {
            var hit = e.target && e.target.closest
                ? e.target.closest('[data-widget="pushmenu"], [data-lte-toggle="sidebar"], [data-bs-toggle="sidebar"]')
                : null;
            if (hit) {
                userToggledSidebar = true;
                document.body.classList.remove("bn-no-anim");
                setTimeout(saveSidebar, 450);                     // đợi hiệu ứng đóng / mở xong rồi mới lưu
            }
        });
        window.addEventListener("pagehide", saveSidebar);         // chuyển trang: lưu trạng thái đang thấy
        window.addEventListener("beforeunload", saveSidebar);
    }

    /* ---------- 1. Sáng / tối ---------- */
    function saved() {
        try { return localStorage.getItem(KEY) || "light"; } catch (e) { return "light"; }
    }
    function save(mode) {
        try { localStorage.setItem(KEY, mode); } catch (e) {}
    }
    function apply(mode) {
        document.documentElement.setAttribute("data-bs-theme", mode);       // Bootstrap 5.3
        if (document.body) { document.body.classList.toggle("dark-mode", mode === "dark"); }
        var btn = document.getElementById("bn-theme-toggle");
        if (btn) {
            btn.textContent = mode === "dark" ? "☀️" : "🌙";
            btn.title = mode === "dark" ? "Chuyển sang giao diện sáng" : "Chuyển sang giao diện tối";
        }
    }
    apply(saved());   // áp dụng sớm để tránh nháy trắng khi tải trang
    applySidebar();   // áp dụng sớm trạng thái menu bên cạnh đã lưu

    function findNavbarList() {
        var nav = document.querySelector("nav.navbar") || document.querySelector(".main-header, .app-header");
        if (!nav) { return null; }
        var lists = nav.querySelectorAll("ul.navbar-nav");
        return lists.length ? lists[lists.length - 1] : null;   // danh sách cuối = bên phải (menu người dùng)
    }

    function initThemeToggle() {
        if (document.getElementById("bn-theme-toggle")) { return; }
        var btn = document.createElement("a");
        btn.id = "bn-theme-toggle";
        btn.href = "#";
        btn.setAttribute("role", "button");

        var bar = findNavbarList();
        if (bar) {
            btn.className = "nav-link";
            var li = document.createElement("li");
            li.className = "nav-item";
            li.appendChild(btn);
            bar.insertBefore(li, bar.firstChild);
        } else {
            btn.className = "bn-floating";   // không tìm thấy thanh trên -> nút nổi góc phải dưới
            document.body.appendChild(btn);
        }

        btn.addEventListener("click", function (e) {
            e.preventDefault();
            var next = document.documentElement.getAttribute("data-bs-theme") === "dark" ? "light" : "dark";
            save(next);
            apply(next);
        });
        apply(saved());
    }

    /* ---------- 2. Nút POST nhanh: <button data-bn-post="url" data-confirm="câu hỏi"> ---------- */
    function getCookie(name) {
        var parts = ("; " + document.cookie).split("; " + name + "=");
        return parts.length === 2 ? decodeURIComponent(parts.pop().split(";").shift()) : "";
    }

    function initPostButtons() {
        document.addEventListener("click", function (e) {
            var btn = e.target.closest ? e.target.closest("[data-bn-post]") : null;
            if (!btn) { return; }
            e.preventDefault();
            var question = btn.getAttribute("data-confirm");
            if (question && !window.confirm(question)) { return; }

            var form = document.createElement("form");
            form.method = "post";
            form.action = btn.getAttribute("data-bn-post");
            var token = document.createElement("input");
            token.type = "hidden";
            token.name = "csrfmiddlewaretoken";
            token.value = getCookie("csrftoken");
            form.appendChild(token);
            document.body.appendChild(form);
            form.submit();
        });
    }

    /* ---------- 3. Việt hóa chữ còn sót (chỉ thay khi khớp nguyên chữ) ---------- */
    var VI = {
        "Dashboard": "Tổng quan",
        "Recent actions": "Hoạt động gần đây",
        "My actions": "Hoạt động của tôi",
        "None available": "Chưa có"
    };

    function translateTexts() {
        var walker = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT, null);
        var nodes = [], node;
        while ((node = walker.nextNode())) { nodes.push(node); }
        nodes.forEach(function (t) {
            var tag = t.parentNode && t.parentNode.nodeName;
            if (tag === "SCRIPT" || tag === "STYLE" || tag === "TEXTAREA") { return; }
            var text = t.nodeValue.trim();
            if (Object.prototype.hasOwnProperty.call(VI, text)) {
                t.nodeValue = t.nodeValue.replace(text, VI[text]);
            }
        });
    }

    /* Chữ gợi ý trong ô tìm kiếm trên thanh menu: "Tìm kiếm Sản Phẩm..." -> "Tìm sản phẩm…" */
    function tidySearchPlaceholders() {
        var inputs = document.querySelectorAll("nav.navbar form input[placeholder]");
        Array.prototype.forEach.call(inputs, function (input) {
            var m = input.getAttribute("placeholder").match(/^Tìm kiếm\s+(.*?)\.*$/i);
            if (m) { input.setAttribute("placeholder", "Tìm " + m[1].toLowerCase() + "…"); }
        });
    }

    /* ---------- Menu bên trái: giữ vị trí cuộn, tự cuộn tới mục đang xem, phản hồi ngay khi bấm ---------- */
    var SCROLL_KEY = "bn-sidebar-scroll";

    function sidebarBox() {
        return document.querySelector("#jazzy-sidebar .sidebar-wrapper") ||
               document.querySelector(".app-sidebar .sidebar-wrapper") ||
               document.querySelector(".main-sidebar .sidebar");
    }

    function initSidebarScroll() {
        var box = sidebarBox();
        if (!box) { return; }

        function saveScroll() {
            try { sessionStorage.setItem(SCROLL_KEY, String(box.scrollTop)); } catch (e) {}
        }
        function restoreScroll() {
            var v = null;
            try { v = sessionStorage.getItem(SCROLL_KEY); } catch (e) {}
            if (v !== null) { box.scrollTop = parseInt(v, 10) || 0; }
        }
        // nếu mục đang xem nằm ngoài vùng nhìn thấy thì cuộn menu tới đó
        function showActive() {
            var link = box.querySelector(".nav-link.active");
            if (!link) { return; }
            var b = box.getBoundingClientRect(), l = link.getBoundingClientRect();
            if (l.top < b.top + 40 || l.bottom > b.bottom - 40) {
                box.scrollTop += (l.top - b.top) - box.clientHeight / 2 + l.height / 2;
            }
        }

        restoreScroll();
        window.addEventListener("load", function () { restoreScroll(); setTimeout(showActive, 120); });
        setTimeout(showActive, 250);                         // chờ Jazzmin đánh dấu mục đang xem
        box.addEventListener("scroll", saveScroll, { passive: true });
        window.addEventListener("pagehide", saveScroll);
        window.addEventListener("pageshow", function () { document.body.classList.remove("bn-navigating"); });

        box.addEventListener("click", function (e) {
            var a = e.target && e.target.closest ? e.target.closest("a.nav-link[href]") : null;
            if (!a) { return; }
            var href = a.getAttribute("href") || "";
            if (!href || href.charAt(0) === "#" || a.target === "_blank" || e.ctrlKey || e.metaKey || e.shiftKey || e.button) { return; }
            saveScroll();
            // phản hồi ngay: tô sáng mục vừa bấm, làm mờ nội dung trong lúc trang mới tải
            Array.prototype.forEach.call(box.querySelectorAll(".nav-link.active"), function (x) { x.classList.remove("active"); });
            a.classList.add("active");
            document.body.classList.add("bn-navigating");
        });
    }

    /* Jazzmin bọc ô "thao tác hàng loạt" bằng select2 và đôi khi hiện cả danh sách gốc lẫn danh sách select2.
       Gỡ select2 ở đây để dùng ô chọn gốc của trình duyệt. */
    function nativeActionSelect() {
        var $ = window.jQuery;
        if (!$ || !$.fn || !$.fn.select2) { return; }
        $(".actions select").each(function () {
            if ($(this).data("select2")) { $(this).select2("destroy"); }
            $(this).removeClass("select2-hidden-accessible").removeAttr("aria-hidden tabindex");
        });
    }

    function init() {
        window.addEventListener("load", function () { setTimeout(nativeActionSelect, 0); });
        initSidebarMemory();
        initSidebarScroll();
        initThemeToggle();
        initPostButtons();
        translateTexts();
        tidySearchPlaceholders();
    }

    if (document.readyState === "loading") {
        document.addEventListener("DOMContentLoaded", init);
    } else {
        init();
    }
})();
