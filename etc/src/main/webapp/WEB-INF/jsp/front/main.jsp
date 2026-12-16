<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="tiles" uri="http://tiles.apache.org/tags-tiles"%>

<jsp:include page="/WEB-INF/jsp/layout/front/nav.jsp"/>
      <header class="masthead">
            <div class="container px-4 px-lg-5 h-100">
                <div class="row gx-4 gx-lg-5 h-100 align-items-center justify-content-center text-center">
                    <div class="col-lg-8 align-self-end">
                        <h1 class="text-white font-weight-bold">Personnal Project</h1>
                        <hr class="divider" />
                    </div>
                    <div class="col-lg-8 align-self-baseline">
                        <p class="text-white-75 mb-5">Hello, Thank You For Your Visiting</p>
                        <a class="btn btn-primary btn-xl" href="#services">Find Out More</a>
                    </div>
                </div>
            </div>
        </header>
        <!-- Services-->
        <section class="page-section" id="services">
            <div class="container px-4 px-lg-5">
                <h2 class="text-center mt-0">Use Technology</h2>
                <hr class="divider" />
                <div class="row gx-4 gx-lg-5 justify-content-center">
                    <div class="col-lg col-md-4 col-sm-6 text-center">
                        <div class="mt-5">
                            <div class="mb-2">
                                <i class="devicon-java-plain colored" style="font-size: 4rem;"></i>
                            </div>
                            <h3 class="h4 mb-2">JAVA</h3>
                            <p class="text-muted mb-0"></p>
                        </div>
                    </div>
                    <div class="col-lg col-md-4 col-sm-6 text-center">
                        <div class="mt-5">
                            <div class="mb-2"><img src="/assets/front/assets/img/springboot.png"/></div>
                            <h3 class="h4 mb-2">Spring/SpringBoot</h3>
                            <p class="text-muted mb-0"></p>
                        </div>
                    </div>
                    <div class="col-lg col-md-4 col-sm-6 text-center">
                        <div class="mt-5">
                            <div class="mb-2">
                                <i class="devicon-javascript-plain colored" style="font-size: 4rem;"></i>
                            </div>
                            <h3 class="h4 mb-2">JavaScript</h3>
                            <p class="text-muted mb-0"></p>
                        </div>
                    </div>
                    <div class="col-lg col-md-4 col-sm-6 text-center">
                        <div class="mt-5">
                            <div class="mb-2">
                                <i class="devicon-mysql-plain colored" style="font-size: 4rem;"></i>
                            </div>
                            <h3 class="h4 mb-2">MySQL</h3>
                            <p class="text-muted mb-0"></p>
                        </div>
                    </div>
                    <div class="col-lg col-md-4 col-sm-6 text-center">
                        <div class="mt-5">
                            <div class="mb-2">
                                <i class="devicon-oracle-original colored" style="font-size: 4rem;"></i>
                            </div>
                            <h3 class="h4 mb-2">Oracle</h3>
                            <p class="text-muted mb-0"></p>
                        </div>
                    </div>
                </div>
            </div>
        </section>
        <!-- Portfolio-->
        <div id="portfolio" class="py-5">
            <div class="container px-4 px-lg-5">
                <div class="row gx-4 gx-lg-5">
                    <!-- 왼쪽 열: Project Name -> 웹 개발 -->
                    <div class="col-md-6 text-center mb-4 mb-md-0">
                        <div class="portfolio-box-caption">
                           
                            <div class="project-name fw-bold fs-4 mb-4">Project Name</div>

                            <h3>웹 개발</h3><br/>
                            <div class="project-name">횡성군청 민원 웹 시스템 구축</div>
                            <div class="project-name">울산상공회의소 페이지</div>
                            <div class="project-name">마리뷰 홈페이지</div>
                            <div class="project-name">Stop-TB 결핵협회</div>
                            <div class="project-name">K-Best 고등기술연구원</div>
                            <div class="project-name">경우시스테크 DSP 관제/관측 페이지</div>
                            <div class="project-name">컬쳐랜드 기프트플레이</div>
                            <div class="project-name">인하우스카운슬포럼 페이지</div>
                        </div>
                    </div>

                    <!-- 오른쪽 열: Project Name -> 유지보수 -->
                    <div class="col-md-6 text-center">
                        <div class="portfolio-box-caption p-3">

                            <div class="project-name fw-bold fs-4 mb-4">Project Name</div>

                            <h3>유지보수</h3><br/>
                            <div class="project-name">꼼꼼한 서울씨</div>
                            <div class="project-name">고양시청 역사박물관</div>
                            <div class="project-name">한국해양조사원협회</div>
                            <div class="project-name">오토앤몰</div>
                            <div class="project-name">삼성디스플레이</div>
                            <div class="project-name">중증장애인생산품 수의계약 대행 지원시스템</div>
                            <div class="project-name">한국지방세연구원 법령정보시스템</div>
                            <div class="project-name">국제환경규제사전대응 지원시스템ComPass</div>
                            <div class="project-name">한국보건의료정보원</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Call to action-->
        <section class="page-section bg-dark text-white">
            <div class="container px-4 px-lg-5 text-center">
                <h2 class="mb-4">Free Download at Start Bootstrap!</h2>
                <a class="btn btn-light btn-xl" href="https://startbootstrap.com/theme/creative/">Download Now!</a>
            </div>
        </section>
       
	 <jsp:include page="/WEB-INF/jsp/layout/front/footer.jsp"/>
                <!-- Bootstrap core JS-->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
        <script src="https://cdnjs.cloudflare.com/ajax/libs/SimpleLightbox/2.1.0/simpleLightbox.min.js"></script>
        <script src="/assets/front/js/scripts.js"></script>
        <script src="https://cdn.startbootstrap.com/sb-forms-latest.js"></script>