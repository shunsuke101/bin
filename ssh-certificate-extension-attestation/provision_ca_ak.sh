SSH_DIR=$HOME/.ssh
TEST_DIR=$HOME/test/ssh-attestation
AK_HANDLE=0x81010003

ssh-keygen -f ${SSH_DIR}/ca.key -t ed25519
ssh-keygen -f ${SSH_DIR}/test_cert -t ed25519
mkdir -p ${TEST_DIR}
tpm2_createprimary -C o -c ${TEST_DIR}/primary.ctx -G rsa2048 -g sha256
tpm2_create -C ${TEST_DIR}/primary.ctx -u ${TEST_DIR}/ak.pub -r ${TEST_DIR}/ak.priv -G ecc:ecdsa:null -g sha256 -a "fixedtpm|fixedparent|sensitivedataorigin|userwithauth|restricted|sign"
tpm2_load -C ${TEST_DIR}/primary.ctx -u ${TEST_DIR}/ak.pub -r ${TEST_DIR}/ak.priv -c ${TEST_DIR}/ak.ctx
tpm2_evictcontrol -C o -c ${TEST_DIR}/ak.ctx ${AK_HANDLE}
