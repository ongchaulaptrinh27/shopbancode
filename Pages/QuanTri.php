<?php
include('../system/header.php');
CheckSession();
?>

<main class="main-content w-full px-[var(--margin-x)] pb-8">
    
        <div class="flex items-center space-x-4 py-5 lg:py-6">
          <h2 class="text-xl font-medium text-slate-800 dark:text-navy-50 lg:text-2xl">
          Thông Tin Quản trị Viên
          </h2>
        </div>
        
        
        <div class="mt-3 grid grid-cols-1 gap-4 sm:grid-cols-1 sm:gap-5 lg:grid-cols-1 lg:gap-6">
            <div class="card space-y-6 p-4 sm:px-5">
             <div>
              <h2 class="text-lg font-medium tracking-wide text-slate-700 line-clamp-1 dark:text-navy-100">
               Quản Trị Viên : <?=$system32['quantri1'];?>
              </h2>
            </div>
<script>
function copyText() {
    var alertText = document.querySelector(".alert h2").textContent.trim();
    var tempTextArea = document.createElement("textarea");
    tempTextArea.value = alertText;
    document.body.appendChild(tempTextArea);
    tempTextArea.select();
    document.execCommand("copy");
    document.body.removeChild(tempTextArea);
    swal("Thành Công!", alertText, "success");
}
</script>
            
            <div class="alert rounded-lg bg-info px-4 py-4 text-white sm:px-5">
        <p>- Họ Và Tên : <?=$system32['quantri1'];?></p>
        <p>- Zalo Cá Nhân : <?=$system32['zalo1'];?></p>
        <p>- Facebook Cá Nhân : <?=$system32['facebook1'];?> </p>
        <p>- Email : <?=$system32['email1'];?></p>
        <p>- Youtube : <a href="<?=$system32['youtube1'];?>"><b><?=$system32['name_ytb1'];?></b></a></p>
        </div>
             
             
            </div>
            
        </div>
        
        <div class="mt-3 grid grid-cols-1 gap-4 sm:grid-cols-1 sm:gap-5 lg:grid-cols-1 lg:gap-6">
            <div class="card space-y-6 p-4 sm:px-5">
             <div>
              <h2 class="text-lg font-medium tracking-wide text-slate-700 line-clamp-1 dark:text-navy-100">
               Quản Trị Viên : <?=$system32['quantri2'];?>
              </h2>
            </div>
<script>
function copyText() {
    var alertText = document.querySelector(".alert h2").textContent.trim();
    var tempTextArea = document.createElement("textarea");
    tempTextArea.value = alertText;
    document.body.appendChild(tempTextArea);
    tempTextArea.select();
    document.execCommand("copy");
    document.body.removeChild(tempTextArea);
    swal("Thành Công!", alertText, "success");
}
</script>
            
            <div class="alert rounded-lg bg-info px-4 py-4 text-white sm:px-5">
        <p>- Họ Và Tên : <?=$system32['quantri2'];?></p>
        <p>- Zalo Cá Nhân : <?=$system32['zalo2'];?></p>
        <p>- Facebook Cá Nhân : <?=$system32['facebook2'];?> </p>
        <p>- Email : <?=$system32['email2'];?></p>
        <p>- Youtube : <a href="<?=$system32['youtube2'];?>"><b><?=$system32['name_ytb2'];?></b></a></p>
        </div>
             
             
            </div>
            
        </div>
            
</div>
          </div>
</div>
        
      </main>

<?php 
include('../system/footer.php');
?>