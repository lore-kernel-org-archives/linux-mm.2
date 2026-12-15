Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5F449606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PirzafxA
Received: by kanga.kvack.org (Postfix)
	id 3B8266B05BB; Tue, 15 Dec 2026 16:54:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 390E76B05BC; Tue, 15 Dec 2026 16:54:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 230C06B05BD; Tue, 15 Dec 2026 16:54:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E6E316B05BB
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:54:23 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 540701607C4
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:23 +0000 (UTC)
X-FDA: 85547571606.22.93081AB
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by imf03.hostedemail.com (Postfix) with ESMTP id 985012000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:21 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=PirzafxA;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of 3DLchawgKCGECL9SK9BJFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--dmatlack.bounces.google.com designates 209.85.161.70 as permitted sender) smtp.mailfrom=3DLchawgKCGECL9SK9BJFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--dmatlack.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371661;
	b=k1cFoQaR2/ijZltyymoPYmvvqKU9VxJqwEvH/6uVBxAS5ILdXu5nvTzNv3Me7ldsUJjRrY
	DTj3STHr6Jakc+NN2owEruY9V9vtUhfuH5Lcd0turKESuvraoKIKGjvAwdCMVSKoAaEiuN
	AHFu2RTkdWQOlk1EWbWhhVAfIWQiFUA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371661;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jasII1J0TS3jtG5Cr/pvSmJWGn5adGlVLRbrrWpKrhk=;
	b=qICN2vbS3mi0o8BymGSusj3kq3fdah/gqJ27cU1YRJcx+OfMpjGxq05B5y8kH1dHxB+Rz3
	HQn1Iu+mZ8uF7VyStDdvjgDgaoOHziHEh/Lu42gJliQwzhLVuihsp6gMZL4QHQmK0KAkkS
	QxbeNruHC5X42elZwLc9zvPI1TpuDXU=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=PirzafxA;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf03.hostedemail.com: domain of 3DLchawgKCGECL9SK9BJFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--dmatlack.bounces.google.com designates 209.85.161.70 as permitted sender) smtp.mailfrom=3DLchawgKCGECL9SK9BJFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--dmatlack.bounces.google.com
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71dfacfe8b8so1578436eaf.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371661; x=1797976461; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jasII1J0TS3jtG5Cr/pvSmJWGn5adGlVLRbrrWpKrhk=;
        b=PirzafxAzDHQJUHeq87l7hs/BxDJ28B/26HtYT4CuDOTT3pQNdSwzKGrybzovrZ8Sz
         HBENFtsDQ031sAG4kuUA3m9DFRq/cnGemEtS3MFXsUUj0smta12J8+EakorouXbYyOhv
         FMocVz3p3YyVedcWDkZAO0CEke4UZAZ+FhgSfvWshy/WbQDBcKYrHsUJ440Y/R3tmedT
         BwNHMUx6kH8b358SwVxhO4JK8iAKlSe+Ukni5tcdFQkJ96GZ2XVNq8/qI4KNPQzd2Eu6
         YjyF6ahv7aBmulipqPPL1qVEM0VQFQE50Go7KGr87pHZqRJgmERbhQE8aZvt+5ZQWgVk
         EfdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371661; x=1797976461;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jasII1J0TS3jtG5Cr/pvSmJWGn5adGlVLRbrrWpKrhk=;
        b=2xdQXzR2N7QDPRStVMZjg/O0jABIkuXI5cofiM3a/SrA5+E7nJf8VBLhB/Ff4plTOO
         NUeWbHoKHBED25+Kw7MkSp39ydMuLJ+Mgk4Vfo4l9ksvYQoZRnJ0gWrLu0g9RagvaUf4
         2K5NBRJ1gIHBr2a8tZzkHDYHW/RMb6zwgBM270QgOmWGiwa9TqqfmjBsSrsCJtIB2Ful
         3ZUAAFWrwisOOWYCXMxd2VhHG+dr11BnQL8qCNAqzRYcfIJgA8jWfPJ1tff6XC6gSFTS
         XfCv9NHVhCUZrvjBKz3eJLrKuNlZg8SihDOGjM+TUqbohpPajsLe4zw66Ocj6sGqU118
         gVzA==
X-Forwarded-Encrypted: i=1; AL+hErFVsXvPxLMEl0lQNzqYdshD5ZOufSxGibWAgaCEtYUabcNwdKip88HmfvVvR1nx/7zv30VUNYfqvA==@kvack.org
X-Gm-Message-State: AB4q+uEmI/DgufS70NHAVdKNG9DypJMGmz4nOR7qBRfHkK/ElS2LJFyz
	HvrwQkQ9cFOlgbSvUJhZ8eo/AEFgrqXflw40LrVIyneH6QLHu05+E7mf6gJq2W7iGPv7rWW0K2C
	zxKKkmrCOdsgESw==
X-Received: from jabci14.prod.google.com ([2002:a05:6638:3d8e:b0:61c:f132:938b])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4dc6:b0:71b:7b35:562e with SMTP id 006d021491bc7-71fe3d50fc9mr105678eaf.8.1797371660507;
 Tue, 15 Dec 2026 13:54:20 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:56 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-11-dmatlack@google.com>
Subject: [PATCH v3 10/20] PCI/ASPM: Save L1SS state in the saved config store
From: David Matlack <dmatlack@google.com>
To: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	David Matlack <dmatlack@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, Jason Gunthorpe <jgg@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Josh Hilke <jrhilke@google.com>, Kenneth Feng <kenneth.feng@amd.com>, 
	Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	"Oliver O'Halloran" <oohall@gmail.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Samiullah Khawaja <skhawaja@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
	Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: qri7ahihrq9ianfbcqrqo8kftgrihcrh
X-Rspamd-Queue-Id: 985012000E
X-HE-Tag: 1797371661-784831
X-HE-Meta: U2FsdGVkX1+zsvE8eBKaN0tQwqaY4l4AU0Zh2+E5DnMWofVADrvZv47cUKr/iz76qfmMcWiSOuJjCIv3SPNOQ6KLA+wWfoXKWV5d9HACqc7w0ui3BMsTimQxmam0CJ5iEzyy3mR6vZ9exGTVLwnRuE1XgGWbDLFnOa/XHggbrgR5l360xcwKNR2p1P5dL7LcfDuWiJIElBtl+rEoUddG1IFsYVguWClz8ddp37PqRyuRfWHO35+E6rtLtrF7I/S3p7wb8C6XpooPHDKkGnjIYYsIBOkFYRbFwv9VRcTrXkQL7mP0EnbYN1rGBwneAStT6S82AfHrhnhdsDPR6mLFc/cKhoRv7FNarPaZDVc+Sb98ry138YYeHJb48FpNd9MN85PxtkqHxCdoIwVhqoArDW97OU6q2zUsZE2tyWaSCSUMu7R403lD+F+ySvqD9znqs/AwpY9xnhVHKL1IeDxXjWup7wHzKtZORSKpsfokjKKZIwTL19NxZkmQC3/zKMIMFbQsbns5lv+6dsdG2TxjDWXmOVQ4Z9bmcPjoliwFcg7ODjJycpME3CaNOEINO/4Vpv7GsdqSfJBTFSd/VycKUxOrlIsguHm0ez2xSGAMc+uj5i3vqGz8nRFm4ODu8ISWIo+rbwYuLGA7G2/8A4tKnzXRhsfzM4iU2OXA8J8SZGzZQKKlesRn7m89Ya5xhV1SG9VNF05eMgWzdzrcUk0buTl6yuk9ceT0081TUwo0iG/kuMxmdEngVC2ksrvW8MQHRNKhVF953qOy7avGePw6ZZDQPRyv3mXVye1ZC5anrdyQmUujKWih0OBYwNQeXkqrKEU1arIsnZakGp5yZoQVcKvtobUi8qQgG5X1VAZZ130sCVyXejOv79nT5upN7WSPf11SEdFRH1/xnbOaPWnpiJIudBofwRxmzdGdV4GifGE0U2BBS57S1LGtutSMYgtL2bFhy0lY6V6Ee9Byhjq
 Y05ZXgtt
 nz6qn+sNpv7JfS7Gq1aJzAj06zP9nfKVyDAwE++SpEbyz6kSMeOJAqBpHzjBWaFLNyZs/ENii9qDK4E5A3+4dkcvhkE/FEIn/1xREO9QnWJbg/ztw3hXqbn8yVjnEPXQ92/x4I/qXShIJvk/WYH/DsnfQrwhZkoaS5UH+tqfwLWKnnMa2hfShS1ulegrptbNvJhAywYAVss/k5WzE3QLVxBLPLsjPXWuAOLJZIyu9VDtEWByfoFDPqYJhzDLVXf6f8hPK9+vuj1J3PzUzJsufm4vpmVRBPyJciksVLvg11DiRtp6cCZnaIFO99z+Wf6DeQrHcIt4VnfY9aRuwXvyEFkWgKp93NxufDAacPfQ5BQeTauQdCGwIsrpdc3eELJDv+YuXQdTqQCkpfkTxGJNw2CCUi71a5qQYhJi54g8D0rAIEBonNncJgdKG/SfV7WflzRI/map859KqxGwev8B1cPwPCIq9GyLHVCWOI2Wce/sACtuAR5IjfxMaS8jNz308SegTlXzSsBI2OEPNMdfj9VnK68ab2o7zZ9CPlIIrb6b/5aHRbM0rQF3Ks9vHyEdYrCC+NA8/QKNYUWgrp2vO/2vfyTsYSS0j93kyEKdNE0XRjYgxNAUFkuXGeiY5gcbDBmr/DMvjMnrrKTTXOs7zRYteTAkbac1z3HIf+BP/j5vjA6OW3RhJRVbWZ6zp0P6WSrWXdK+9WSI4nR89O/cPxBExqlJFKm5x+IY697S5DGVcNcTM9Xje7dj90OI6XjObguOm67vjFBXQwtRl1CETE63oJTSkQcDL4u5h
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Save and restore the L1 PM Substates control registers through the
per-device saved config store instead of a private pci_cap_saved_state
buffer.

pci_restore_aspm_l1ss_state() needs both the Upstream and Downstream
Port's saved L1SS configuration, and had to fetch two buffers and decode
each by index. Read the saved values by configuration space offset
instead, which names the register at every use. Skip the restore unless
both devices' L1SS registers are reserved, as it was skipped before if
either buffer was missing.

Reserve PCI_L1SS_CTL1 and PCI_L1SS_CTL2 with a single request in
pci_reserve_aspm_l1ss_state(), since they are adjacent DWORDs. Skip the
reservation when the device has no L1SS capability, which
pci_add_ext_cap_save_buffer() did implicitly.

pci_configure_aspm_l1ss() allocated the buffer, but it runs from
pci_configure_device(), before pci_init_capabilities() initializes the
saved config store. Keep finding the capability there, and reserve the
registers from pci_allocate_cap_save_buffers() with the other
capabilities.

No functional change intended, other than dropping the per-capability
error message.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c       |  1 +
 drivers/pci/pci.h       |  1 +
 drivers/pci/pcie/aspm.c | 61 ++++++++++++++++++-----------------------
 3 files changed, 29 insertions(+), 34 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 555f6fb9ffb2..718a971dbfb3 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -3782,6 +3782,7 @@ void pci_allocate_cap_save_buffers(struct pci_dev *dev)
 	pci_reserve_pcie_state(dev);
 	pci_reserve_pcix_state(dev);
 	pci_reserve_ltr_state(dev);
+	pci_reserve_aspm_l1ss_state(dev);
 
 	pci_allocate_acs_save_buffer(dev);
 	pci_allocate_vc_save_buffers(dev);
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index df3ff5ea6e7d..579f32a86e98 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -1166,6 +1166,7 @@ void pci_save_ltr_state(struct pci_dev *dev);
 void pci_reserve_ltr_state(struct pci_dev *dev);
 void pci_restore_ltr_state(struct pci_dev *dev);
 void pci_configure_aspm_l1ss(struct pci_dev *dev);
+void pci_reserve_aspm_l1ss_state(struct pci_dev *dev);
 void pci_save_aspm_l1ss_state(struct pci_dev *dev);
 void pci_restore_aspm_l1ss_state(struct pci_dev *dev);
 
diff --git a/drivers/pci/pcie/aspm.c b/drivers/pci/pcie/aspm.c
index 02185642b1fc..db59a537eb8b 100644
--- a/drivers/pci/pcie/aspm.c
+++ b/drivers/pci/pcie/aspm.c
@@ -67,22 +67,26 @@ void pci_restore_ltr_state(struct pci_dev *dev)
 
 void pci_configure_aspm_l1ss(struct pci_dev *pdev)
 {
-	int rc;
-
 	pdev->l1ss = pci_find_ext_capability(pdev, PCI_EXT_CAP_ID_L1SS);
+}
 
-	rc = pci_add_ext_cap_save_buffer(pdev, PCI_EXT_CAP_ID_L1SS,
-					 2 * sizeof(u32));
-	if (rc)
-		pci_err(pdev, "unable to allocate ASPM L1SS save buffer (%pe)\n",
-			ERR_PTR(rc));
+/*
+ * Called from pci_init_capabilities(), not pci_configure_aspm_l1ss(), which
+ * runs before the saved config store is initialized.
+ */
+void pci_reserve_aspm_l1ss_state(struct pci_dev *pdev)
+{
+	if (!pdev->l1ss)
+		return;
+
+	/* PCI_L1SS_CTL1 and PCI_L1SS_CTL2 are adjacent DWORDs */
+	pci_saved_config_reserve(pdev, pdev->l1ss + PCI_L1SS_CTL1,
+				 2 * sizeof(u32));
 }
 
 void pci_save_aspm_l1ss_state(struct pci_dev *pdev)
 {
 	struct pci_dev *parent = pdev->bus->self;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
 
 	/*
 	 * If this is a Downstream Port, we never restore the L1SS state
@@ -99,32 +103,21 @@ void pci_save_aspm_l1ss_state(struct pci_dev *pdev)
 	 * Save L1 substate configuration. The ASPM L0s/L1 configuration
 	 * in PCI_EXP_LNKCTL_ASPMC is saved by pci_save_pcie_state().
 	 */
-	save_state = pci_find_saved_ext_cap(pdev, PCI_EXT_CAP_ID_L1SS);
-	if (!save_state)
-		return;
-
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(pdev, pdev->l1ss + PCI_L1SS_CTL2, cap++);
-	pci_read_config_dword(pdev, pdev->l1ss + PCI_L1SS_CTL1, cap++);
+	pci_saved_config_save_dword(pdev, pdev->l1ss + PCI_L1SS_CTL2);
+	pci_saved_config_save_dword(pdev, pdev->l1ss + PCI_L1SS_CTL1);
 
 	/*
 	 * Save parent's L1 substate configuration so we have it for
 	 * pci_restore_aspm_l1ss_state(pdev) to restore.
 	 */
-	save_state = pci_find_saved_ext_cap(parent, PCI_EXT_CAP_ID_L1SS);
-	if (!save_state)
-		return;
-
-	cap = &save_state->cap.data[0];
-	pci_read_config_dword(parent, parent->l1ss + PCI_L1SS_CTL2, cap++);
-	pci_read_config_dword(parent, parent->l1ss + PCI_L1SS_CTL1, cap++);
+	pci_saved_config_save_dword(parent, parent->l1ss + PCI_L1SS_CTL2);
+	pci_saved_config_save_dword(parent, parent->l1ss + PCI_L1SS_CTL1);
 }
 
 void pci_restore_aspm_l1ss_state(struct pci_dev *pdev)
 {
-	struct pci_cap_saved_state *pl_save_state, *cl_save_state;
 	struct pci_dev *parent = pdev->bus->self;
-	u32 *cap, pl_ctl1, pl_ctl2, pl_l1_2_enable;
+	u32 pl_ctl1, pl_ctl2, pl_l1_2_enable;
 	u32 cl_ctl1, cl_ctl2, cl_l1_2_enable;
 	u16 clnkctl, plnkctl;
 
@@ -139,17 +132,17 @@ void pci_restore_aspm_l1ss_state(struct pci_dev *pdev)
 	if (!pdev->l1ss || !parent->l1ss)
 		return;
 
-	cl_save_state = pci_find_saved_ext_cap(pdev, PCI_EXT_CAP_ID_L1SS);
-	pl_save_state = pci_find_saved_ext_cap(parent, PCI_EXT_CAP_ID_L1SS);
-	if (!cl_save_state || !pl_save_state)
+	/* CTL1 and CTL2 are reserved together */
+	if (!pci_saved_config_reserved(pdev, pdev->l1ss + PCI_L1SS_CTL1) ||
+	    !pci_saved_config_reserved(parent, parent->l1ss + PCI_L1SS_CTL1))
 		return;
 
-	cap = &cl_save_state->cap.data[0];
-	cl_ctl2 = *cap++;
-	cl_ctl1 = *cap;
-	cap = &pl_save_state->cap.data[0];
-	pl_ctl2 = *cap++;
-	pl_ctl1 = *cap;
+	cl_ctl1 = pci_saved_config_get_dword(pdev, pdev->l1ss + PCI_L1SS_CTL1);
+	cl_ctl2 = pci_saved_config_get_dword(pdev, pdev->l1ss + PCI_L1SS_CTL2);
+	pl_ctl1 = pci_saved_config_get_dword(parent,
+					     parent->l1ss + PCI_L1SS_CTL1);
+	pl_ctl2 = pci_saved_config_get_dword(parent,
+					     parent->l1ss + PCI_L1SS_CTL2);
 
 	/* Make sure L0s/L1 are disabled before updating L1SS config */
 	pcie_capability_read_word(pdev, PCI_EXP_LNKCTL, &clnkctl);
-- 
2.98.0.rc1.299.g237ac43ce3-goog


