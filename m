Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A122606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:55:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cKD3CyNs
Received: by kanga.kvack.org (Postfix)
	id A97236B05C1; Tue, 15 Dec 2026 16:54:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A6ED36B05C2; Tue, 15 Dec 2026 16:54:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 936726B05C3; Tue, 15 Dec 2026 16:54:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5F58A6B05C1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:54:30 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8960A1C004D
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:25 +0000 (UTC)
X-FDA: 85547571690.21.436D2F6
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by imf08.hostedemail.com (Postfix) with ESMTP id C667616000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:23 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=cKD3CyNs;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf08.hostedemail.com: domain of 3DrchawgKCGMENBUMBDLHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--dmatlack.bounces.google.com designates 209.85.161.70 as permitted sender) smtp.mailfrom=3DrchawgKCGMENBUMBDLHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--dmatlack.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371663;
	b=sAv8qilZVrLaRMhDcwcKwq7dSVrKOse1z2oTPBNIP4rRxvVvlWUG/Eq+YHfyzKmjlqJz+0
	QN55SHVKAf7GmJ1o4UK6iO/Oe0Zdx777hXrlyAHs3+uJAdXju/s9nbpSFN3W8Sw6qvU1YA
	74Voyedc7ybpe1xjvZjP9J7UiogCcCU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371663;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oaJkEXB8Iuwc9RJF1X5HoLegsuqLA/Aq+MrYUmgZ0VQ=;
	b=0bJ7u1d21eRtlRY0gR6F2r0NzF/zrqWfEnmlx6o9o/HgJLYdqi04z8DQeEBGo2zI9QJ+Pt
	K6iGij7JKgkujbfd3sQUzHy3yp54qazbwL7EgeU87f3W1UjBwufzQrcSCkxIvTanzww0oO
	46/WdAZprdcR3ezyLvj2k3yn+w4j0n8=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=cKD3CyNs;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf08.hostedemail.com: domain of 3DrchawgKCGMENBUMBDLHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--dmatlack.bounces.google.com designates 209.85.161.70 as permitted sender) smtp.mailfrom=3DrchawgKCGMENBUMBDLHPPHMF.DPNMJOVY-NNLWBDL.PSH@flex--dmatlack.bounces.google.com
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-702889d6f22so720213eaf.3
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371663; x=1797976463; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oaJkEXB8Iuwc9RJF1X5HoLegsuqLA/Aq+MrYUmgZ0VQ=;
        b=cKD3CyNs3FcBWFDV5DL9z+zj1CRLGFRlPlAXplOMKwA5jVgLPhemPA4JPnS5SYdNtc
         rSkRag/MMBfb2i51GoY9lOzgocSI5VE63iPBXcTQ0VCsTOkU23nqg6bv5q7sTLNtr0Gb
         tWLM/brR4z1E3qqt8Z489NmnsSah4eIEl7soWsuxYgA9H7b8rv4iSpEgKqS93dCGH6T7
         WGzZ548daPdseVS0es0JzpCV3Q6/LQLg8lG9kGxmkiXjCgfUN3Q2pwvzLf06pwJ9X7kP
         x8FavJzr1P/7qvVJspyB6Z0RQI6TI52B5RDxkv1Y6qkBPwmc9BT8zlEZL5oj2dwqMvCG
         0EXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371663; x=1797976463;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oaJkEXB8Iuwc9RJF1X5HoLegsuqLA/Aq+MrYUmgZ0VQ=;
        b=K6u4XE9gg8C5NGHg04oMCWo72N3w469Lp1a9gvBu/hQKKC0VYGt8xHDpvSgtFCxyTR
         IqI+K5GoXcDZLu7H9vSeTFv6JQRgDvtlWdIBN67JAFjFSCohOSytvnHm+G5fNRNFTu66
         LjXa7pOu5ctq7YH9fPu3zDqv9DkQ6nSIDZfMa4QeaO8MOLPTTwNULqSP0cpMD3uSYYp5
         XIieWyEx/sMj2iH+ADgHDffkkL/UYyJU7Kd2sbNHOHuH6LJnFfzS4LJHMfEy/q+YfUuk
         nR+BwvqvyJ4gq19+/y6eQ70B3yUBgI3tNTm6awqbZ3mqufd/cpbMihoc+alD0o7DzZRE
         FzmA==
X-Forwarded-Encrypted: i=1; AL+hErHql9B2y7E7/fW1P2RirMR0tx/Td1EasJSYv8bktM/SU2ceDC76XMVXNDnGTijZvN8Co5DMkihDgA==@kvack.org
X-Gm-Message-State: AB4q+uEfkPD/9E8bDO9qeqX4iJMcBHzm1lmFIU+Y9DPK7IAlBleRjH8U
	KvaTFBG4QqiN8mGnfByvNIV7rvU9ps4eZif+m1YuNJfHQ2s6w8DM8DeF8ga7R6W5BYxPBX8dg84
	UvvXrDkXAfqkzBw==
X-Received: from iovs22.prod.google.com ([2002:a05:6602:2bd6:b0:9e9:e318:2af9])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:e18:b0:71a:fb85:d073 with SMTP id 006d021491bc7-71ff902cf91mr46795eaf.85.1797371662743;
 Tue, 15 Dec 2026 13:54:22 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:58 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-13-dmatlack@google.com>
Subject: [PATCH v3 12/20] PCI/PTM: Save PTM state in the saved config store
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
X-Rspamd-Queue-Id: C667616000E
X-Stat-Signature: ynutx6n3uox8mg5it7swjzthoh6bn6jo
X-Rspam-User:
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797371663-943785
X-HE-Meta: U2FsdGVkX1/WuUlR5cKdhSNzUENYOsCXg8pi4qwL0Srm95YOvMZQPlZ1CFkqM84pjHK6Ja7Vsl7vB+qoyStsoEbOuafQHIs5k2tZrYOJywEaCG//A90GRSpdEYVbh/ManMrHQxxk7gH79SWIrxWLcHH8YCU4AMPEmdTrJQeWfzGfXQc1O/1gso7U7o/iGOGzYkbDvlbK78Jgj+MFnX7msHHSYozf+8pENDW45So5LXqsSgiYU0JrwklUozsudjhwSWs5X7iwRm1oX7f/dDE4D4gXu2Qc9HKO+luj4U0BpZiy/vwCZicizOtvn+3oUAaQx1E7XxeewEOWutfY+1ItCTTg5VUd/o0ObPBPKJQao6MTCdB7swrhHa6PosLP+0iNdGqG1VtBT257dgqMkzvvCA+JvldnkdpgpBQMEnsysjAEGJGnKLHpomaPdWj/4U8MujKfcNfgeO1M9MzW56i5iwua/F62gnqv0tro2Y/R7vt5COYKNQc912rWxLYV1uWZnKE/UZ9CbTSSbT61cdXF7wyD8Gve+2Mepxx2dWHCO6Ku0Or5CS1fOvcO5zyATXJbCrtGUIbRV5swaP9vtLTBSARZ+sJVcN8+6Yq6zQ0xoBAidboojprc5t4+kGz7INOxJvwSxoqPdqZgJSAlrtpOajSbF0cST9xRA7h4yIXdicz9exQcIC6klegUy+oBkmjsRlV8++NKo5wfkirCpwUrEOzKg/mdiD/YvSEBCI3/OOI19hTHYZJ3hvlLz8RXTp+f/rKwlgyu4YNBirXvXxybK/+MC5//7bI6Xztwc+V2unIil/ZGmIYmkMEv8nXAsx7azwuUSXZSDx49C3ke+dVZ7qSzW5NvcZYDCcOw5zqgwbGf2kZsvDpgd0zY6/Oo9+x/GPkY5j3j+Pmd3ysxeTCC2WzRoOtOcySnObgmHt5KYBzv5RfBpjHf+SMJlPxziiW0wEPaubZGWA26Ku+EA91
 GgxmtXeR
 aFciMq34TCM3oQbUvR8x77f5ZqMJs267Sl2ms4taRPw6VCwyktluYnzqhqMjvKj1NbTdy0/jejac0eiij1C9iMgJmq7PRAZ+5JD16qPa/olIcv0tNmpnw2zV1w20R+R5RJdzcIp3Dp1OtjsiQy4kNY60pGOYFoaylpuieOtu2E/r8iWQoovZpoMiR+4J3hJJ1DUfT4KmdCRLckG0sYgzuqRmMCmdv6uG/MSs7/L3KJc7R494JZRzlpuh9dAcn6Z5engKr21NgwA5ckNM+STctg6gWbDJyG9H6HrUoA4luIbhntRI+wqAteDKqnEVU0lSpldlq7UK2Ghu6drCuHfTVIH4XE8MrSHAkoq2/H323QfYn5VFapmTvm1P6+uf0KMvhwUn3G/vvpXlTUUHq8YQ5Q7Pwk2U6YFkPu/i1tBq/HGn4p0g0U7bb8/SK39PFS8zaBrZqGKTjGYMXJ2UYJqbk8qcIhbVP/29akDjRMRM2aAv8RKXZ5Yvsr346NdfLJ/ovlcC52Ud4yXUoDtwdOAq+TXIKO0D3TnnvUiIjPEJRdfX2huCy/yS4jyb93FaR8Uz1pGfDFFvvNnuThCIYVAlD80WAXGesTwXozOxYPTAEdx29DdwolRghHD5K7yJJdnrAuqbIhc2YxqzCIDxhyyDQQUygJ3wbuVEo1jnV3yZOaboL0pY/lC1jcO5HHPprraYQ3GRQiO9g1ptEDBeb5gqKByd4cKp80SqREDymE/LY5z+vTgpi9lGq/sS4Tjv3srHuFKOwAuxxHKB2UX8dh7Qo1Q3LOKqcwwT7bs5v
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Save and restore the PTM Control register through the per-device saved
config store instead of a private pci_cap_saved_state buffer.

Reserve the register in pci_reserve_ptm_state(), called from
pci_ptm_init(). pci_ptm_init() ignored allocation failure of the old
buffer; a failure to allocate the store is now reported once during
device setup.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pcie/ptm.c | 33 ++++++++++-----------------------
 1 file changed, 10 insertions(+), 23 deletions(-)

diff --git a/drivers/pci/pcie/ptm.c b/drivers/pci/pcie/ptm.c
index bd3bd39f6372..b932d0b40b04 100644
--- a/drivers/pci/pcie/ptm.c
+++ b/drivers/pci/pcie/ptm.c
@@ -34,6 +34,11 @@ static struct pci_dev *pci_upstream_ptm(struct pci_dev *dev)
 	return NULL;
 }
 
+static void pci_reserve_ptm_state(struct pci_dev *dev)
+{
+	pci_saved_config_reserve(dev, dev->ptm_cap + PCI_PTM_CTRL, sizeof(u32));
+}
+
 /*
  * Find the PTM Capability (if present) and extract the information we need
  * to use it.
@@ -53,7 +58,7 @@ void pci_ptm_init(struct pci_dev *dev)
 
 	dev->ptm_cap = ptm;
 	atomic_set(&dev->ptm_enable_cnt, 0);
-	pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_PTM, sizeof(u32));
+	pci_reserve_ptm_state(dev);
 
 	pci_read_config_dword(dev, ptm + PCI_PTM_CAP, &cap);
 	dev->ptm_granularity = FIELD_GET(PCI_PTM_GRANULARITY_MASK, cap);
@@ -90,36 +95,18 @@ void pci_ptm_init(struct pci_dev *dev)
 
 void pci_save_ptm_state(struct pci_dev *dev)
 {
-	u16 ptm = dev->ptm_cap;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
-
-	if (!ptm)
+	if (!dev->ptm_cap)
 		return;
 
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_PTM);
-	if (!save_state)
-		return;
-
-	cap = (u32 *)&save_state->cap.data[0];
-	pci_read_config_dword(dev, ptm + PCI_PTM_CTRL, cap);
+	pci_saved_config_save_dword(dev, dev->ptm_cap + PCI_PTM_CTRL);
 }
 
 void pci_restore_ptm_state(struct pci_dev *dev)
 {
-	u16 ptm = dev->ptm_cap;
-	struct pci_cap_saved_state *save_state;
-	u32 *cap;
-
-	if (!ptm)
-		return;
-
-	save_state = pci_find_saved_ext_cap(dev, PCI_EXT_CAP_ID_PTM);
-	if (!save_state)
+	if (!dev->ptm_cap)
 		return;
 
-	cap = (u32 *)&save_state->cap.data[0];
-	pci_write_config_dword(dev, ptm + PCI_PTM_CTRL, *cap);
+	pci_saved_config_restore_dword(dev, dev->ptm_cap + PCI_PTM_CTRL);
 }
 
 /* Enable PTM in the Control register if possible */
-- 
2.98.0.rc1.299.g237ac43ce3-goog


