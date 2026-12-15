Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 484B5606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:54:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XhnYq1F8
Received: by kanga.kvack.org (Postfix)
	id 037666B05B8; Tue, 15 Dec 2026 16:54:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 00E0F6B05B9; Tue, 15 Dec 2026 16:54:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E3ED36B05BA; Tue, 15 Dec 2026 16:54:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A59256B05B8
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:54:22 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 0B6CA120428
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:21 +0000 (UTC)
X-FDA: 85547571522.08.97A0C02
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	by imf01.hostedemail.com (Postfix) with ESMTP id 4DF3040007
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:19 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=XhnYq1F8;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf01.hostedemail.com: domain of 3CrchawgKCF8AJ7QI79HDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--dmatlack.bounces.google.com designates 209.85.161.71 as permitted sender) smtp.mailfrom=3CrchawgKCF8AJ7QI79HDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--dmatlack.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371659;
	b=b4UIlPlLqOZFpix7qjsWrNLmgobUPKhbZmNm25Fu/BdO/+4F2uy9BL98lJm3+G43taOcsg
	6eOH+p5Nwhl/fGrikaKiVCn5CrUQ3+1CU2nYmAROf1vHupQnzyBhimNh90EuwUdh/C5ROe
	JgzTL25iJR9+WCOBa2M7C5GYnegd3tI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371659;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JSZJwTre9zhvr+H3v3DfAH1jc3Bte1uHm+4l5qZyB5s=;
	b=0dox4W9fCWW6/eH++xb+39iRhxXziFELCewavcua5n9Vu98d03jnpu9LGxEP+FeLvmkGE9
	ZNN/qbfJLuKb3/OLlgA4E6atj5HFzktGLTpsmbvQl7WjMPIUDJT2Qncvi6y8/8I9EMIt5N
	WCu84lafCimPuRxx/lVTDF32dGb1PFM=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=XhnYq1F8;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf01.hostedemail.com: domain of 3CrchawgKCF8AJ7QI79HDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--dmatlack.bounces.google.com designates 209.85.161.71 as permitted sender) smtp.mailfrom=3CrchawgKCF8AJ7QI79HDLLDIB.9LJIFKRU-JJHS79H.LOD@flex--dmatlack.bounces.google.com
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-702889d6f22so720135eaf.3
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371658; x=1797976458; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JSZJwTre9zhvr+H3v3DfAH1jc3Bte1uHm+4l5qZyB5s=;
        b=XhnYq1F88raD7RaXUSYwKxArI2UWyd8Tsn69ZHTZ3Ts5E731B0Uk2DTGio0D92oNGw
         FeVkrEGQCE4gduo2WLJS2Dg4sbHjH7k/35ZyAuJarnr6g5loprD4oCarBtC18PsIjW+P
         Y/g/MCiX06XB6GmX/AmjQ+D5jCbT6vHcSdjqSnjYQDmw95ZLK8GAgqzsQaEXE9zcAVof
         /LbBzSFHkuCZqpI1hMtCE0WvWd7k3US+hO1G04jfmC79AAwilawUPEzZ85gb7GD9MXPJ
         VAkCjMNppFqjekCy8HttI4u4ep/TyCEsokSfcE3Zy5G3KMG2WUiksXKDwLduN/q/EesQ
         7uHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371658; x=1797976458;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JSZJwTre9zhvr+H3v3DfAH1jc3Bte1uHm+4l5qZyB5s=;
        b=ZyufIzvZ7/sovCJ3nFzLstfBgfkwX5ZVnlslPyb2eYUWV7dhQgCvgAj0HpdBYF0AZk
         bJu6/yU5Z8zLutpF9X78cGAiZq/a+6q1sK/iyHgkDoT5VdCFyyoCXlqEwiDnVNUwRrBo
         dKIecJ+1MNQoPKkVWpwVLcqv6FzFnCyJ7Yknj1JgKWkaFbA33oNioLiFJJiHVsVWTVGS
         A701ytSFTp0WK8c316b8l1Qm80x5tX9rcV1OiP4pcd5oX3pyiV5RYSXvD9ulQe+5YZsr
         xH4e1KJucOtuRQJWiH1YDNmRXLPy63KbuHvW+8D5dMtgSBYvmmDzTayxXh2YvOxTg7c9
         4vjg==
X-Forwarded-Encrypted: i=1; AL+hErFFzthSkNI2qXNVhrVCJ5nEKW4fZv9YxM0nX6hBMQNvCKZHjMNgZ6fQ3roySIFVSr97bregjo0H0w==@kvack.org
X-Gm-Message-State: AB4q+uGHWHPl7Sg9pLGA8PKuFk2l1M4BgnIC8SmimF8blT1P9xabMMdl
	oNHDPFt3/Ts0kVrfZff8d2ay49TvYCX2I9fEKxvkZ53MiYcvwAFz7TIYWmf4803y3s47lSXMupQ
	Q97HwyVcHSSp27g==
X-Received: from ioty15.prod.google.com ([2002:a05:6602:172f:b0:9c7:7dbd:f35a])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:616:b0:71f:b7e2:526c with SMTP id 006d021491bc7-71ff347801dmr84612eaf.35.1797371658184;
 Tue, 15 Dec 2026 13:54:18 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:54 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-9-dmatlack@google.com>
Subject: [PATCH v3 08/20] PCI: Save PCI-X state in the saved config store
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
X-Stat-Signature: sz9u3347s3a1sjpyg4ikpm4if6p8daam
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 4DF3040007
X-Rspamd-Server: rspam07
X-HE-Tag: 1797371659-635124
X-HE-Meta: U2FsdGVkX1+7ahgVp7hiYuY9L47lhXKJdeJfEUqLrQrzlb6Uo2Um/h+JecHLQb4n1AooGSgpmbVdqMSAJu69oYXS1Qu2XPCx1Tg2L1WkjomlUkLdTWbcz1KE+3NEyMwk3TJVb1wKBDtIlArwBd7k/XPFaG69lAG5GWsL/+l+V9BkL5wcV1eAbjl6y0JVQrxw9cCJLKXzs/Rq0+VLmZeSEdJ+vu8CSV8ezUGcumoSOtPfrzFy+KS099cHGhFRXihOB3WWjfxGkADeNlvE4briknF4AdrrdtjxZRkC5mZe7/eT8ItkFeVyoC69fIRjN26y2yJmnjG3wsNeyAz0YwNRQufZXrFsCh8vm2RgQnErwDK1uBD6TWN1LDBYFcvpeah7AQr2xC9uHa1VZ3oPuLU20gHtfBshEn8vkI055beP6Jar+ZNShHe1gBhtVowIfaGSn/0hXFkYsbbpBEux5fl/2pQTrnSpUU6iApIH6JM+t/ElO8mftoeqRd7HLCxedzfN6xuWz6zGJB1zMPI+rp9jSl/2sd2cEKzDIJqq9ZKk6ey1OeoDa+YLoANM55Z6vMmn3JsRHqza8HiO7tioMFU6laLqTMJbGvJ0KAUdnMoMzNP667xNx4pgGWvM/jtq0IVhNyiqFtSGM8NlKBa0SEmVJXzvO4XwBMqPsr9s/EI98qu4Mb3TDGweW2OGXKGytbl3zrCce8pr+R1O2AQQQ9hOwKhuD1ROiV/fCqSdrP3HlqRV8wrJ6eKieQYRzUPrfRIjUPUsD8oQkH1kerDOFPP1xbJNYxwf7MGkHB+8kN8u/RdyBlnnO83lCn7wrWpS/xf/ZYuCl7SXlX44/gPdq4aUN2euT9L/SHVsMairY5wdcZ3Jy0zJfWdHMX4mnM5Wycqqodqctj+Y5j6Z1vwXY1OGWM5o3NQBMkFWTBfpBImIfmb5nTXiDWGV2xKX+YXAbWoJ7bIYNQ/DA/P+s5YyI/z
 jgcfKNw/
 og8Pn93PZYHMDf4SZy7fYrA1nbJhyTXis22havWW0CsR/Vi43BYT2rBrroBbR+XvNbMhtoH4C0YkRs4luKCCcah4dVEeDKmVt6bd+exd0L3JGbwLonCYyjeY6PQKpQi2aQLfaxsnFUTO8vAxDKzb/Axes1hqZwiB5scjdpX5oQfCFFaqdwTdfTYt/S18EUkF/xUY1kmfncmhj6d7uLcPlUz49sNM7D/l7t1xP7uXfbTr/GKrpbxQJIjXD1OmndmMamQlsamG2Ng3aenzrWG64avmAQDc/BQB3dfc1aAUsL8vnLjkOmCIU/0tKtVfp5hDPxZTw8hn4GjXjsilXj9DdxgO8sdiCtutQBzgplKHtow2EIGxVaZG6PJmCm2XuH/bejUY3Zg4tJjyNhNoGaR1V6TIjeLyL9IAC/Pn/a6yKy7cJTYJCFukPLpJJTDQSctAXpB82UmtbEI0653Il6iNHNnv5w5DymKFpcaETXTHU+IacXjx5UoNdvY/V5RwA1RxK/LbHmXA2lfG378aoonMhEeY54eGx4LpmmToQ4tHZAsmEHuKuZHSXwIAn3BNd+gnKkKUvg6CI6YxqMD8qFWgi/JKCH6EpcSORV0DXv7D7XjUbfB3QniEwdiUzdO6P5xYjmDTve5K4vzvR6XVAC6XqGHwSgQRDNylKZt2DPy93vRg/tdUs1O6dmORHrYV8ovdcX5PzUIRZZFN9oEDp4pvwXS0A0/C7e+USJIhVOxpk6O/p3YbW7IUmGPMllFK3hYJR6BrNC1zC7DmmCvXyZRxsGQEegw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Save and restore the PCI-X Command register through the per-device saved
config store instead of a private pci_cap_saved_state buffer.

Reserve the register by its configuration space offset during device
setup, in pci_reserve_pcix_state(), so that the save and restore paths
no longer have to locate a buffer.

Make pci_save_pcix_state() void, so pci_save_state() no longer fails with
-ENOMEM when the PCI-X save buffer is missing. A failure to allocate the
store is reported once during device setup instead.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c | 44 +++++++++++++++++---------------------------
 1 file changed, 17 insertions(+), 27 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 1b4028de81c1..c8884ce2d2f6 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1945,40 +1945,37 @@ static void pcie_update_saved_devctl(struct pci_dev *dev, u16 clear, u16 set)
 	pci_saved_config_set_word(dev, pos, (devctl & ~clear) | set);
 }
 
-static int pci_save_pcix_state(struct pci_dev *dev)
+static void pci_save_pcix_state(struct pci_dev *dev)
 {
 	int pos;
-	struct pci_cap_saved_state *save_state;
 
 	pos = pci_find_capability(dev, PCI_CAP_ID_PCIX);
 	if (!pos)
-		return 0;
+		return;
 
-	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_PCIX);
-	if (!save_state) {
-		pci_err(dev, "buffer not found in %s\n", __func__);
-		return -ENOMEM;
-	}
+	pci_saved_config_save_word(dev, pos + PCI_X_CMD);
+}
 
-	pci_read_config_word(dev, pos + PCI_X_CMD,
-			     (u16 *)save_state->cap.data);
+static void pci_reserve_pcix_state(struct pci_dev *dev)
+{
+	int pos;
 
-	return 0;
+	pos = pci_find_capability(dev, PCI_CAP_ID_PCIX);
+	if (!pos)
+		return;
+
+	pci_saved_config_reserve(dev, pos + PCI_X_CMD, sizeof(u16));
 }
 
 static void pci_restore_pcix_state(struct pci_dev *dev)
 {
-	int i = 0, pos;
-	struct pci_cap_saved_state *save_state;
-	u16 *cap;
+	int pos;
 
-	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_PCIX);
 	pos = pci_find_capability(dev, PCI_CAP_ID_PCIX);
-	if (!save_state || !pos)
+	if (!pos)
 		return;
-	cap = (u16 *)&save_state->cap.data[0];
 
-	pci_write_config_word(dev, pos + PCI_X_CMD, cap[i++]);
+	pci_saved_config_restore_word(dev, pos + PCI_X_CMD);
 }
 
 /**
@@ -1998,11 +1995,7 @@ int pci_save_state(struct pci_dev *dev)
 	dev->state_saved = true;
 
 	pci_save_pcie_state(dev);
-
-	i = pci_save_pcix_state(dev);
-	if (i != 0)
-		return i;
-
+	pci_save_pcix_state(dev);
 	pci_save_dpc_state(dev);
 	pci_save_aer_state(dev);
 	pci_save_ptm_state(dev);
@@ -3789,10 +3782,7 @@ void pci_allocate_cap_save_buffers(struct pci_dev *dev)
 	int error;
 
 	pci_reserve_pcie_state(dev);
-
-	error = pci_add_cap_save_buffer(dev, PCI_CAP_ID_PCIX, sizeof(u16));
-	if (error)
-		pci_err(dev, "unable to preallocate PCI-X save buffer\n");
+	pci_reserve_pcix_state(dev);
 
 	error = pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_LTR,
 					    2 * sizeof(u16));
-- 
2.98.0.rc1.299.g237ac43ce3-goog


