# In WSL2 Ubuntu 22.04
source build/envsetup.sh
lunch twrp_r860-eng
mka recoveryimage
# Output: out/target/product/r860/recovery.img
# Then pack to .tar for NetOdin:
tar -cf OnyxRecovery_R860.tar recovery.img