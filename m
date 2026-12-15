Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EFD560A3807
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WSCuHpSq
Received: by kanga.kvack.org (Postfix)
	id 650846B05B5; Tue, 15 Dec 2026 16:54:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 629026B05B6; Tue, 15 Dec 2026 16:54:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 53DB06B05B7; Tue, 15 Dec 2026 16:54:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 004E16B05B5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:54:18 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A48B380800
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:16 +0000 (UTC)
X-FDA: 85547571312.21.1985436
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by imf29.hostedemail.com (Postfix) with ESMTP id D95AE120005
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:14 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WSCuHpSq;
	spf=pass (imf29.hostedemail.com: domain of 3BbchawgKCFo5E2LD24C8GG8D6.4GEDAFMP-EECN24C.GJ8@flex--dmatlack.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=3BbchawgKCFo5E2LD24C8GG8D6.4GEDAFMP-EECN24C.GJ8@flex--dmatlack.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371655;
	b=PahbHg8pwotMFqCVhL6rc1f6SZgoLCHO9fRu6ksi/NZc91O66NHq3mfN7FCsHu4va0xepC
	MlM5zY02mSuP7wofqXDQGz8Mz1dDv0zK4J6kcS8lzu2qqCk58w4b82XCnCOsXFfIJzWEdE
	laGOuPv/x2KFwEr+QBCIHRo2AQX/KVc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371655;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hI2l/spf3cMgMx4gb8YKPyG/S5wFcS36QLoVkZQEf44=;
	b=6lsrg3w7PHqot5UxLhi1E6CicgfekF+MQuNc0v7uwvdOVXiKSYvpEpt8Car0omIOMP6iXF
	J/2iZPGLAZcu+zwrofG6gbI6wa0rGDoozQddut/MR0izJdDWlgZx/jqV9vut3WEsbwApAf
	tyRLf6dOwymWOGG/cdA8srcdlRGmTJA=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=WSCuHpSq;
	spf=pass (imf29.hostedemail.com: domain of 3BbchawgKCFo5E2LD24C8GG8D6.4GEDAFMP-EECN24C.GJ8@flex--dmatlack.bounces.google.com designates 209.85.210.71 as permitted sender) smtp.mailfrom=3BbchawgKCFo5E2LD24C8GG8D6.4GEDAFMP-EECN24C.GJ8@flex--dmatlack.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-863a494dddaso2218410a34.1
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371654; x=1797976454; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hI2l/spf3cMgMx4gb8YKPyG/S5wFcS36QLoVkZQEf44=;
        b=WSCuHpSqdXz/MNKrdQ7M9HhXCVMgybKNgEL8Onc9r08exByPPqGh767OzmZKJVoT68
         qAFDoaXF7R1e2vIWykI7KmMsCobQ8AiXB6o8RJZ2lNuFIR7Hp+HsHx5KYzsW8xcA47RS
         eerY/gQz0YwyyJNPKRy20WF1vDWVnjrRJllwxosSkoIt3GEZqs6DVF3aaDqw3e24xH+E
         qDN67Pf4mk3Ct6q+Qrluk1lCgmyPDhJ4qWXhnB2cegAuix/JmYTJKD8fp0tYMHZcPW2X
         ucJmKPETc5a06RuONfa+qzBlWOpfRcs9bFjXV8hWVAdBRxdBXmkdLX836HzBILlbwrn9
         HpzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371654; x=1797976454;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hI2l/spf3cMgMx4gb8YKPyG/S5wFcS36QLoVkZQEf44=;
        b=DIOleSlf+4df7/DwLfVTKySFHD2jTQ/iiYkbPD3AMarTHDFHBLot49RrTQRifmHrUD
         0doJKgEWOsRRsznZY5Cya4SjgAN4UmhtUnFvPxfDK2KFpBdANQmJs7eutnLsaVl/wuX8
         vaU6gnaL0qDznFFBSoudb7BlOMMqj5WDPHmZ/G/TCH4ynXYhjqOjEIAqfSywcjfuQsvL
         ys6RD+Edud2DV1ygNLsVNFvKFxUESA8Gn2oCG+oskUGYqI8Z61mFhlZ3168i1Q4uIcui
         BRZuexJ8QHysNkzNeEOAY8kgu6sd6gs7imZYEDeIwMyRPRGRSaGOxU80JQp6JZAYgflt
         p11A==
X-Forwarded-Encrypted: i=1; AL+hErEZH7FdE15FGuLqE30uAFCayyt6NxLMbotmTjAdSyAypcxvtfc9Gkpc/gqqTPvQBo2Nu1mOM9buEA==@kvack.org
X-Gm-Message-State: AB4q+uHUxTk0cQ+vJ6LxJRbCMrScjLLU1b8KBP2kdZK58TxdPX9TWynM
	fg0AWce52VpOMcoANr3C+cEqa/YzzalBZf2gIJ6ELueiLPN5Yte2oJueoElGZ6N5ocv48daLf4t
	DBFu8gjlh0SaOLg==
X-Received: from ioit2-n2.prod.google.com ([2002:a05:6602:89c2:20b0:9c7:75ad:5e7b])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:603:b0:71b:7a73:de5d with SMTP id 006d021491bc7-71ffc569c50mr35825eaf.17.1797371653657;
 Tue, 15 Dec 2026 13:54:13 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:50 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-5-dmatlack@google.com>
Subject: [PATCH v3 04/20] PCI: Move the saved config space header into struct pci_saved_config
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
X-Rspam-User:
X-Rspamd-Queue-Id: D95AE120005
X-Rspamd-Server: rspam03
X-Stat-Signature: rm1u8a8646o9fb51jggp1dffciewy1ns
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797371654-816569
X-HE-Meta: U2FsdGVkX1/z8ipzt5gvbnJnQHDZAkpkZQWepAk/Nkvp9XxMtWdTehMihCx6NZvClZyw/VMs27Xt9lmfoyFGEnv2xCj4iBtQ0Q/iGVXUxHY72HcT9sZfl9gRtXzNljevCFx331WKFgYQImSLkzyaBPYZo1H1zTKCc++nVtsYqeDFQafGDWs/c4VIKhYDwtBc2PjuS8ZRVviJzzI6hdpizrecWV2MkoShb+WMKMeggS8ho4eIo2fBhInHqu1r/H2zRWT2iFBFdccJvP0as8/u06owwqTiOgESWK6QoKd0v6CgjAhcQzmyRlXrtBMZPCgl0/RFhDXqA2cWCgqqRbggJd60Gp81dqkQ00ysQHkndsXFSWkBWo8pJU2Dsg/8NZt5mijm2tL2GoXjQo4OaVW4AA1oVdS12iBmeK9R0zoKeq/awbZl3H+kptTVOIoQRUnxjC7m8l6Rz+626kNtaUXzDHbJJuvLeVDsphgWl0wbe6OVdnvjx02Jy5YgFZ8H7u7b4+ZFE5+KqoLNBC0DXR3sdUfRA3mPSEyw78h2RX5yckSTVJBNWNw2ubmxoGLYgL4myoMcs5ysS00jvqjeN2rs9wf2q9HkHS4nLd8j6OGYKIVzZB19C9SMVO79tOWBPJG75tyxNi0M7NldjPmap7JGi5xNs7brupOaXiZUAY+xSH51pVhniYOmcvIoJ09OmZOYmlZVdCrrIW+4tEcFGckARscqJnKlgie7WvH/ILkKz+QVVFms/F2906WgDfLfaG4ive9zrRHHrNTH7sPqlcapM6DyVA7gS+g14th1wXdGFwMZaCEv/DDnmM3VudgIuR8zoKnY+lyx1dzhfkLfR1TpNeOujbu/+tdNu9PsElUCeVShU5IonRePtHz5HD7JtCl0hrbeO+hKQYG7jtJkEwdGHvse2Vuzhcy1z9B1M6RZoFPm3/LyQJpInsaOd9PVTHIyCihlEPpxaNw4qirgVBS
 GRx2jRsr
 paKB9DoNpZsxWGLbMeZcQOH1mm/YZ4FmwSzaoVSLjUAkC/VrpxjBlciH/tAxA82m+JatGMo85/R/j6SoaJQklama+GsqyP5SsQ58U5/hrdtHjP5yGZTAtaFOmoRzip7JeBE/5XawQL69Ttp5GP8RlQ4JFJv0NVBfhg/g0d6E0qqwVHtWskYauy4EL79GxYsQa3THsrP6h86MvwoTGtWPvoUZfybWipMQOQmkYNnqOQO17mXuOeE9VXc+V+sSGH6SOMO/vkqXmmXuitvzd9BjWAQswLOauc4F+vMgZRss2hMXFJribpYkFQumSOP1VI8eFmUfu/bUECck9/QVVUTIUq10d+js+T+vQuBoT2amlpjkv9S7L68eNwK1u8soRpaggRrjLwbnyVT0oKAYJwYcC3qro9U1h+C2yV7mhrZDYllTHdJGje09gfHCZqVH4fx+2a/uzict/XW1ly+G9SRCrMTIa73UPBX1zGZ3QdCeP+9FlRgYwkqdW2u9d8eJk+1etf793ktbNOoZsWJdy6x/QN2EsOd5XOavSD43jy84PxjSWXdeb1XSk4C0UdEm/CsWIVScp/0SQd3OQtJAUBRyFB24durxEWiRSMRwR5fur6FxETj9HWyOIZLmPa/b/4ts8SKJN+UjrZ0AeNMGEu9bDxxzOIndFd9wS8HTaxJjHLkkl2kNxPlxX/r9UITGDhU8lFv+Oe4X4CecQ/MuUpVzXpQScATU1PtqTXcZdYw6IpdrAd4zeHg5KN9VCWUrwb7ld1nkOtUhruLoL8oV2ECKRYB8D8wycaV/NyeqoHovrL2DJL6H80GSjreuxzolxDDhIk3C+i5n54izPbLY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add struct pci_saved_config, embedded in struct pci_dev as saved_config,
and move the saved configuration space header from
pci_dev.saved_config_space[] into its header[] array. Convert
pci_save_state(), pci_restore_config_space_range(),
pci_store_saved_state(), pci_load_saved_state() and the saved
configuration space accessors to it.

struct pci_saved_config will hold everything the PCI core saves from a
device's configuration space, starting with the header. The header stays
embedded in struct pci_dev, as before, so that saving it cannot fail.

No code outside the PCI core accesses saved_config_space[] directly any
more, so nothing else needs to change.

No functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c          | 10 +++++-----
 drivers/pci/saved-config.c |  4 ++--
 include/linux/pci.h        | 14 +++++++++++++-
 3 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index f3d58b5e7a5d..2b685df92a89 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1968,9 +1968,9 @@ int pci_save_state(struct pci_dev *dev)
 	int i;
 	/* XXX: 100% dword access ok here? */
 	for (i = 0; i < 16; i++) {
-		pci_read_config_dword(dev, i * 4, &dev->saved_config_space[i]);
+		pci_read_config_dword(dev, i * 4, &dev->saved_config.header[i]);
 		pci_dbg(dev, "save config %#04x: %#010x\n",
-			i * 4, dev->saved_config_space[i]);
+			i * 4, dev->saved_config.header[i]);
 	}
 	dev->state_saved = true;
 
@@ -2013,7 +2013,7 @@ static void pci_restore_config_space_range(struct pci_dev *pdev,
 
 	for (index = end; index >= start; index--)
 		pci_restore_config_dword(pdev, 4 * index,
-					 pdev->saved_config_space[index],
+					 pdev->saved_config.header[index],
 					 force);
 }
 
@@ -2102,7 +2102,7 @@ struct pci_saved_state *pci_store_saved_state(struct pci_dev *dev)
 	if (!state)
 		return NULL;
 
-	memcpy(state->config_space, dev->saved_config_space,
+	memcpy(state->config_space, dev->saved_config.header,
 	       sizeof(state->config_space));
 
 	cap = state->cap;
@@ -2132,7 +2132,7 @@ int pci_load_saved_state(struct pci_dev *dev,
 	if (!state)
 		return 0;
 
-	memcpy(dev->saved_config_space, state->config_space,
+	memcpy(dev->saved_config.header, state->config_space,
 	       sizeof(state->config_space));
 
 	cap = state->cap;
diff --git a/drivers/pci/saved-config.c b/drivers/pci/saved-config.c
index 8c0addc496c4..26ffba2c7980 100644
--- a/drivers/pci/saved-config.c
+++ b/drivers/pci/saved-config.c
@@ -34,7 +34,7 @@ u32 pci_saved_config_get_dword(struct pci_dev *dev, unsigned int off)
 	if (!pci_saved_config_valid_off(off))
 		return 0;
 
-	return dev->saved_config_space[off / sizeof(u32)];
+	return dev->saved_config.header[off / sizeof(u32)];
 }
 EXPORT_SYMBOL_GPL(pci_saved_config_get_dword);
 
@@ -52,5 +52,5 @@ void pci_saved_config_set_dword(struct pci_dev *dev, unsigned int off, u32 val)
 	if (!pci_saved_config_valid_off(off))
 		return;
 
-	dev->saved_config_space[off / sizeof(u32)] = val;
+	dev->saved_config.header[off / sizeof(u32)] = val;
 }
diff --git a/include/linux/pci.h b/include/linux/pci.h
index a8075a246b18..1385ac94845c 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -334,6 +334,18 @@ struct pci_vpd {
 	u8		cap;
 };
 
+/**
+ * struct pci_saved_config - a device's saved configuration space
+ * @header: the configuration space header
+ *
+ * Private to the PCI core, defined here only so that it can be embedded in
+ * struct pci_dev. The header is embedded so that saving it cannot fail. Use
+ * pci_saved_config_get_dword() to read a saved value.
+ */
+struct pci_saved_config {
+	u32		header[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
+};
+
 struct irq_affinity;
 struct pcie_bwctrl_data;
 struct pcie_link_state;
@@ -522,7 +534,7 @@ struct pci_dev {
 	atomic_t	enable_cnt;	/* pci_enable_device has been called */
 
 	spinlock_t	pcie_cap_lock;		/* Protects RMW ops in capability accessors */
-	u32		saved_config_space[16]; /* Config space saved at suspend time */
+	struct pci_saved_config saved_config; /* Saved config space */
 	struct hlist_head saved_cap_space;
 
 #ifdef CONFIG_HOTPLUG_PCI_PCIE
-- 
2.98.0.rc1.299.g237ac43ce3-goog


