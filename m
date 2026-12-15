Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78AF7606A33E
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G2sIQZbi
Received: by kanga.kvack.org (Postfix)
	id 64FCF6B05B1; Tue, 15 Dec 2026 16:54:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 600EC6B05B4; Tue, 15 Dec 2026 16:54:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4CFDC6B05B5; Tue, 15 Dec 2026 16:54:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A4D556B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:54:15 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 42B191A01F8
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:13 +0000 (UTC)
X-FDA: 85547571186.05.0F5688D
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by imf11.hostedemail.com (Postfix) with ESMTP id 8B34D40009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:11 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=G2sIQZbi;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf11.hostedemail.com: domain of 3ArchawgKCFc2BzIAz195DD5A3.1DBA7CJM-BB9Kz19.DG5@flex--dmatlack.bounces.google.com designates 209.85.161.70 as permitted sender) smtp.mailfrom=3ArchawgKCFc2BzIAz195DD5A3.1DBA7CJM-BB9Kz19.DG5@flex--dmatlack.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371651;
	b=jFgn2lkR9X+GNlk+DbzRiE3clkHPjwSIXl8YEBgCX7DJINNQ4FhXDKa+A9VlAGwGCqxcwJ
	9MwBefWdEesYxfoq6/Wd6OqsOGAgdaFnwd+vK4L2NRaYxnoJfl5Mlv3I/8Bi55oFiamf2u
	8MO+fj3H9TeqFc9MB/72DhoduZf1hIo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371651;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
	b=0EljqQMLO7gT/4BcEkQ6Nzq0XSI2eRMl9P76BVJMmilR15LNwCm7RDsVkbGbfptE9bX23o
	DdmI84KJreqCUlpQl0R/ym9qkOTYzAFq1VA5aWfd0KXAvsCoWfZ+GS1a6l9dUelyQh0yFz
	G5d/xlIX7NlX3PP8gPfg+ZjkXWOADfA=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=G2sIQZbi;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf11.hostedemail.com: domain of 3ArchawgKCFc2BzIAz195DD5A3.1DBA7CJM-BB9Kz19.DG5@flex--dmatlack.bounces.google.com designates 209.85.161.70 as permitted sender) smtp.mailfrom=3ArchawgKCFc2BzIAz195DD5A3.1DBA7CJM-BB9Kz19.DG5@flex--dmatlack.bounces.google.com
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71f0c240aeeso249101eaf.2
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371650; x=1797976450; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
        b=G2sIQZbiNSeXPDtgIXUxZy1OarqDli740mSiurzpdBgUAQbyelJj7q4UfplA9zXIu1
         8UQ4gmDndJ+gvfukDJgplbMSsFNywUBrYakIy2vUudw2uJr6pYnoVswN+jTkepsiUyVK
         y2Ky84FHWgG/eydsZiAT5H7rLuf8HdptUIiILLMmX54jOmUD60nBBheXzzWJCziV7yFi
         2jOQ1GwoPAudmA3HDye63TaX8CLDLfbhbtPsgrry2sjYwOlu21SErtAWk5Ck8jaaLIav
         /vJomOjKd7+BGvHLOHJ+sthM97TDt2qs/g0c/gN3T7ClMlA8w0k9KiQlHefBhqB33QTW
         DE+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371650; x=1797976450;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HzB1MlExyyoIIzqB50wBJtT+HkznVWyviqycl5BI1KY=;
        b=VDL1vzvaQ0PmfwD879bIS3HkELtVc5u6ydZiWdRLIHEZZ7E/nBBAhX2CvuUS87Px8c
         D5Z+7lV1ka0DIZ9FtxGRpHf630fDSWN7NTgJEYUMRR0P/flQB3lp8SBf1qgVmpIjqR3u
         iqssx8YcR3QXDGObG/jLpIzT4tMXY6COAemtOlQIOQpzClLeTqHBMZbTUG+rPl7XCpH0
         kF+0adsdyrbuwWcd6zOpGhId3bINlmHREGjlP0YzZ9EnDrz+obHq0PmOgcDpNibojmOI
         tccuZly71i3F85qbxIKMym4cWTOlixHwIvKVK4jXK9jhTPgizfD3PvU69BIcQNhym2qE
         FAhQ==
X-Forwarded-Encrypted: i=1; AL+hErHHdmplndSOMeq4Zp894Xg6K2ax48yZ5KdK/1illb+6u/uYG+2DC5lPOQ/2wt3JwkXundOcNLJIDg==@kvack.org
X-Gm-Message-State: AB4q+uH+x0uIBiWHCryNlSEGnjiT0ZUG6faKl1qP0m4cqbhawov/XAON
	Kpbld0XhL38omQOk7JYhc5fSBdGcwH/k9kdJ675w/z3GgoBdU6R+o2++zMrv703/IZdiW95wV/F
	SfA9wZv728AlqWA==
X-Received: from ilei19-n2.prod.google.com ([2002:a05:6e02:61d3:20b0:54f:e2c8:e431])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c753:b0:71a:fb34:af74 with SMTP id 006d021491bc7-71ff1f25680mr75221eaf.27.1797371650438;
 Tue, 15 Dec 2026 13:54:10 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:47 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-2-dmatlack@google.com>
Subject: [PATCH v3 01/20] scsi: stex: Don't use pci_dev.saved_config_space as
 a scratch buffer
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
X-Stat-Signature: 1f58j58ig3qboag9b1h4cj85cni8w6rs
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8B34D40009
X-Rspamd-Server: rspam07
X-HE-Tag: 1797371651-619470
X-HE-Meta: U2FsdGVkX18mytj5PZB+XFfegu3fmgQaVtj7uRbmz+sPk4YIC1wQtUbH+BAWi4Fpx8FyDRxmEtu8tj0EvbRvit35B9YwK+BpDJvuwno5KidsEGCtDDprWvrp5shFUCeN5yMqsxddTicKas3n4RrCMK0n9sU1eehE+Px7dFVrd0cPt8HjlGOFJi8hM8MCK6SBBXlDXDtJSTO7u5HxIOJEr5Zn7+uBm99LevGUWSAoIVDsRLtJAZqy2WzwpWlG7KVguUg+7S8zc83DbEwr71kGo2P33KIYLcoaM1n/R39dwDl2tlmSr0OMvAtGIo5hzKZ3r7tT21oLPJrxIh8EgHVWM+r7s665dIdNS/HrZFcWabxg18yKRoSq3AbhtoSAZYPkPZ09RICyzAQcVgVRB6IyjrLNZ0hqVKXGV7m7j8ILy3B9yDiyu32hOIGSTnaY02r5qrZm1ve8tZF4MSLxnuyC1ODHK3mr4c28udeReOSuToxsDTIynXrZKTWjnMB+e44WcNhvyRKkwuVxXbEJnFM006K69PlK6Xn3P0dEg6IvbdXTs1VMcynOfl/Y6HoxJbf/49jBj5LmdLaqeSRY7ct13xfhz8wPyF85VRR5PNpiYjgZ0rHHNnvfbLKi3GMDsDr3fSBAknfTPxTF/3OrvA0jsYKiNKBwmuNeGnF9VCKnq1gTJ/LNpxfCWxOuIu37vcjoQA5QFoDqYCWid5qn0nVzKAc5/CTZCKRTJ8yV6KA5PkY7neMX4pNrAnX719UlSIEpKqSeXj/nxyWWh6I5ph+nhN1PjvRjpvVVR/r+Y1XfKjYciNxJRjitR0ViYQ3LDxP+ccCI7kqTt/Z1bSK/CQ0yZ7yB8LFUtGrCRoiGhHqgZjWvc8UIqrEOXbnnA1wrN13XQ4QUE/QOEGr8iuuwsW0+sGCoA49eQZB+LpMJYaHqXoykcYgWunx9xqIwmMum1Vkay/qyW4M3HVEedznLHRM
 im2TZ7z8
 3VvPIuOYfEXx2lS6zNkFdOIl1RT4sGLhiXZPAYMrls2/iPVvzF358OGDfK1rkN36GAaR21vfRVq2+uPZV2NqBGvuX0RtW1y1X5Gz/VooKV4wtUza8kfTc7pRkbaovSBGmnAP3jN/c5W+owW8jj9HlioJtL3jwVZBsUXuP1WWFdvVxhviw3YusavVwW315JSqbtlo82YWfPdonAYZm3sX3+UWn1yJ79QKu5acV6+swIZzEqMKAmCzsIQv05caNJo8e9vx2oS5ruwFeUgHwifwValPvQw4kilTIxtRUhSQ4QXo9hoFsYKFuH82Bc4hFTmuzU+erhds9XAlQKbwekRKLB06zQrYpPMApvtkm7mzMCUo9CSE0onTfFBqupGXHlB8xmK5b1oy9ZHVgn6v9z/rPBCQ8dD2Bckptz36UZbPxGxpRHV1e84awIIlYKtbqoRRZH9tDjXk+GSbDumcXPGbCSlKUAWcgZ9a5ndGhO8ijbqQSrodZrWuTkTUJf1BC69ZJhMY7rum0Ik9kUlicD/KVw74u/FCcPshq6tIcB86CcGdAeGnJw3uKvurJ7TsPCWXiGSmjZLUINLBlWvNDTpKLHDNgTGIx0nfVmDjm53kJ047gflOXe6L6/inMZ6gqEiILqfQZrZrZZcre9EO+MxrjPa6tS5Z78zX3iOWkOuRhlaxoEnfc+soFcOWQK7LNV/bU/WaCkwq99G+5wXYVXGIIh52Ozop+W2t6hbCs26ui/TacoBtQzTKZKnylXk32Nsi5nq01/2M2Mdnc52f+JZwDnusjUyxslOEzp7dMr9X4nBpR5MOBQaLxrTKlQXMaCQUgNUyAVyVGUtjIRbzoGXHE7SEJLXMhfszhtb/8dfHfj5ETEiE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Save the configuration space header in a local buffer around the
secondary bus reset in stex_hard_reset(), instead of in
pci_dev.saved_config_space.

saved_config_space holds the header that the PCI core saved with
pci_save_state() and restores with pci_restore_state().
stex_hard_reset() only needs somewhere to keep the header while the bus
is reset, but borrowing saved_config_space overwrites the PCI core's
saved copy and ties the driver to a field that the PCI core is about to
replace.

The device sees the same configuration accesses as before.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/scsi/stex.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/stex.c b/drivers/scsi/stex.c
index d4899816f7dc..7f14eeab6d18 100644
--- a/drivers/scsi/stex.c
+++ b/drivers/scsi/stex.c
@@ -1306,14 +1306,14 @@ static int stex_abort(struct scsi_cmnd *cmd)
 
 static void stex_hard_reset(struct st_hba *hba)
 {
+	u32 config[PCI_STD_HEADER_SIZEOF / sizeof(u32)];
 	struct pci_bus *bus;
 	int i;
 	u16 pci_cmd;
 	u8 pci_bctl;
 
-	for (i = 0; i < 16; i++)
-		pci_read_config_dword(hba->pdev, i * 4,
-			&hba->pdev->saved_config_space[i]);
+	for (i = 0; i < ARRAY_SIZE(config); i++)
+		pci_read_config_dword(hba->pdev, i * 4, &config[i]);
 
 	/* Reset secondary bus. Our controller(MU/ATU) is the only device on
 	   secondary bus. Consult Intel 80331/3 developer's manual for detail */
@@ -1338,9 +1338,8 @@ static void stex_hard_reset(struct st_hba *hba)
 	}
 
 	ssleep(5);
-	for (i = 0; i < 16; i++)
-		pci_write_config_dword(hba->pdev, i * 4,
-			hba->pdev->saved_config_space[i]);
+	for (i = 0; i < ARRAY_SIZE(config); i++)
+		pci_write_config_dword(hba->pdev, i * 4, config[i]);
 }
 
 static int stex_yos_reset(struct st_hba *hba)
-- 
2.98.0.rc1.299.g237ac43ce3-goog


