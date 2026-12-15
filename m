Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EEDE460A263E
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vs8BXK9N
Received: by kanga.kvack.org (Postfix)
	id E8E4F6B05B4; Tue, 15 Dec 2026 16:54:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E64AC6B05B6; Tue, 15 Dec 2026 16:54:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D542A6B05B5; Tue, 15 Dec 2026 16:54:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 46D9A6B05B3
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:54:16 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id AC5F1A84DB
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:15 +0000 (UTC)
X-FDA: 85547571270.07.EFA702C
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by imf29.hostedemail.com (Postfix) with ESMTP id F29E1120012
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:54:13 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Vs8BXK9N;
	spf=pass (imf29.hostedemail.com: domain of 3BLchawgKCFk4D1KC13B7FF7C5.3FDC9ELO-DDBM13B.FI7@flex--dmatlack.bounces.google.com designates 209.85.210.72 as permitted sender) smtp.mailfrom=3BLchawgKCFk4D1KC13B7FF7C5.3FDC9ELO-DDBM13B.FI7@flex--dmatlack.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797371654;
	b=cp6C8zTtH18lIjKL99vzHIDsZNswBNjXKTAoF6dFf6CIp2UA+I5xt9fcDAiR0o08KtXmo4
	d87ZZ1orSBWktdjtFbs5nDgzxeABBoO7+ktZsawLxsOhIFljL3wknewVTi5SQORqyqu1MX
	0ofVHmlIsf5bkrqd6fRE5Fu2YaY4rNA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797371654;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3YBgAP+ZRAu+6ihCPkk9KpDiY5NgcqvUZlpXHYuwyj8=;
	b=OJxszq5H/5gATnoq5LdfwPz+TRjg/nSGMtn1vQfOhyz58YnLbfV30PfGuAgxtoqsTxP5hK
	L+AD5FPrfLgRAQcU6yPXTr5Bb6QZWSlCiQvxDmqaKFNaRDDtoxu+JA1TVZc0g33jgo/ojm
	8HvQG971Fki84Soco7Dwq1hlfVVjSE0=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Vs8BXK9N;
	spf=pass (imf29.hostedemail.com: domain of 3BLchawgKCFk4D1KC13B7FF7C5.3FDC9ELO-DDBM13B.FI7@flex--dmatlack.bounces.google.com designates 209.85.210.72 as permitted sender) smtp.mailfrom=3BLchawgKCFk4D1KC13B7FF7C5.3FDC9ELO-DDBM13B.FI7@flex--dmatlack.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8649a867ecdso1413006a34.2
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797371653; x=1797976453; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3YBgAP+ZRAu+6ihCPkk9KpDiY5NgcqvUZlpXHYuwyj8=;
        b=Vs8BXK9N89h4dmmD1m85xnJVdRA4dm2HOjcnsIvvXbVsGvDvmH6ICu6LBmAv7P4AWy
         3nmJqvdwusCYv7fE7iN6LyZ0xlTR2N+1F02x49eHXtg/rzFFAW1ga5SiU9y0sUgp0btw
         4Lk5YqGLT+4dmbTEoKzxn9AC8oO8U9Z6HjfYk8U1finsSSQyE0BYVD5y39Ac6DZVqCKC
         7AwJOax6zN+9X4Th9GgqwM1JpbTuhBZKwqRs1HYGoKrv+5JG9X2nM7Bdh7i2PnYbxhzq
         e9CimXJRPlvT48SzBmSyZBUzYtU7bg0It3iRxiiTIAHU2Vp8XVerII4s394GCz683twC
         OJ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797371653; x=1797976453;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3YBgAP+ZRAu+6ihCPkk9KpDiY5NgcqvUZlpXHYuwyj8=;
        b=J/mvCtgHyurlmVM+BbkJM6yERk9stGWJIiEJKUDMpS9ARl6ZCV4uWpmddkZsv6QjBm
         T9OWKO649u1vmABx89oAXivae2zKJlZIsU9hlBbVBASI3DvT4vLy2H1S2Dgvb4t+pIgY
         eI3+g6Ta/VKVEwzTjGHTC4iobgTKExhrAiyAqBghvyAa6Le2hnxNCYeFJ8YH2qFWw72H
         74P/UBf8sC2z8GIwwqD9NHxKZj00lx2wCk8jYyfxs8yypMqqT4wVh0i90eBAYrAQpIal
         hh/V7+EdpEo5UpCTFubSQzP1c52bCySd6Bv59l903k3kI8XGX4M6EK6YYXWrnGCBUD0u
         CX/w==
X-Forwarded-Encrypted: i=1; AL+hErEvZhE0jtCmVNr3J975IPdC2Dx0m0uYsOJVu2qzjRIApNBDFVvxRaytJRxiK6mLapZNWOIMcvz+1g==@kvack.org
X-Gm-Message-State: AB4q+uEtoby8hIvh0l0Krg/1pI64QnVLdu+Gh8hS4KqiZ1GJYs+zk+Ez
	s1w+a/URnh4XfUfaxpOiVpDBO1hEn8edGbkK5aqQNay3lzK/2vtWruJlWmXHjg0X4ANeNfHJF6H
	cYfsudTfeuhUrlQ==
X-Received: from ilax3.prod.google.com ([2002:a92:d303:0:b0:552:f0ad:7d64])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:81c9:b0:71a:fb4b:a99b with SMTP id 006d021491bc7-71ff0434898mr86984eaf.45.1797371652564;
 Tue, 15 Dec 2026 13:54:12 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:49 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-4-dmatlack@google.com>
Subject: [PATCH v3 03/20] drm/amd/pm: Use pci_saved_config_get_dword() to
 restore config space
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
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: F29E1120012
X-Rspam-User:
X-Stat-Signature: pccrasbh1jd7hegpmtez37ah5b9qjfgs
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797371653-895211
X-HE-Meta: U2FsdGVkX1+tUwQUF9U1jhVLVcBKfK7EhvtMrPQNo7ZCoXL9BfvGIkW3RNNQdw+QSjGgGdkDBN80tEFq28sn5Abxp4m1GxoOIz0+TBXSm7z5osJpwpyYtFaDuR1b6uvyX/5GAfNgWokXfmn5cHioX94IzUfZw1irU3GvwgfyfaBoj4APE9GOv4EzHhxoRUxGZhkpAyEFIcSX29l3Qbmdx4+sCEXK0GTL5Pt+z/jaBt1nO3wr7ATYun/G+eY5qcrZ1Kci5Z/p/YLqJ2HHRfg+E6meslkfYrBecce5pAiQuRz/8drMco2nq8evMjCjbZ5K8pBCyIaNyAbsyTSog20XUrlMseyZkQexIgQf1lZfHai/IfSusTXXln2GAPtVtVcFLoKa9p2LNghQPQNUou0Fjm2MM6PHva/bZEDX0syRDpHtot/TcgitiNqLpC32dP9rcPRvXDR4iEAtZLGc2pfw1KoDEolQbkYDUAEVODLj2jYvGx5M5/6qfqEmL8fvIyvWbg7laeHA02FWhaNaija0xoHQqEsIX3+f0JPXMzNTcJA6++fhndw5Euji70c1kOkLgPuKxBjNN6TybAP/eDyWZY1UAught28WvSBhb1UqOFFPZheH4dPp+h25tQ4fnb868ugG0FPLxnbacwK7vb3L2w6k16wdnS5LFYb8UCmF7g4kTu5O6qWgfiH/L52oQzdfr3AL4hXdHRWv/zQqrlVnewaWBxu9sRUKeuUS3ud17uh6H+M1A0BgShYCXT+409zhGL3xvlJeHuJgTpx+9PYsD6UQSnF7MJjs9rh9kkNBSpWhk0fQcsiBV7OEmitn8KQzyInLd+H/3pPe8UP3MPKQtM9ScW9CAEZCnzLWxzKCyV/92yZcgfaTFwApX7wWxB683ct/Rzceoz6E5klTLkuDRNj3QSdnbo9qL588bW0z2+gssKByQaTKIBbV1xAfUnOUmY5Vb5Pz6K2eF+oUSWC
 gbCfFFdr
 4Mfr9Cx7+xiZIXpOztoq9jc6aUam6HDa9kcBO2poyftMI/Kg7L8cF2tj2RP/szbAuyqw9qpjmoBMBBjzmZeO+yTF1dpOQzB37T6RBHVgiGjE6jwkyaP7r4oKmXMKtmBjetBSxlhYO9veyz+CiyYxjElTl+cdSbNmRZTJiKMbZ00ZpOWbc1Cz5VSzE8oj96+bf24XpIsbBuzQwd1wP6BREF4vPPfx5ivK8ErBGFrFyarTOBsTUhuZhXZIMi3+4xqhqqebim2YeY9CMCodhVC/k0As3Vkne6yffmmpQJDTQkKOLESpGyeNkzFTAcOwMoQPyVnxN/wpet7DTYcFnRi5XwupnlylFH+Cg85nWjxU0WJkFUb7/BSHE9IqYZkCzqyODRpxlI4iqaQlRXC9HJ6R7HVBtMufMXNi5Mm4ZF1WNUjckVyIc7zMWGQUwapwQCdghxCWfa9Y+QTvwvlZMkKnYm5DKZEmHwrdSAB+TgE2W1gms9HdDmpqu1fxEl2YVngCHdbhjDyD/H77pWRCbx0TxqsbgiejH49WnmTHmJkK+lDB3v6UjycPmPX4xi0s2UbAmniHOSN6AL16AM2HkodGagRCpYU1reacA8IMMLwFnqHbsHwkqrwBZ3IcB9YHBCjCZXPE9SJiDS59jjQunjE6stwuDe4eIwF3HUXPBzjoTtMgeNJ+/sS2ZPG8GstucB3zFshld/JMjjyobRX04x3jnoB7kHxncP0PbI/P7oTub+AZSZ4k3fHO5wS4MbOgas/zKfWOGACctPLeeOo9ojQYdcN5QwNKcCRXowMMa7T1elS46twEBYt81MNUZLn9hPOwauySw8+jmWdspWj0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Read the configuration space header saved by the PCI core with
pci_saved_config_get_dword() in smu_v13_0_6_restore_pci_config(),
instead of reading pci_dev.saved_config_space[] directly.

The PCI core is changing how it stores a device's saved configuration
space, and saved_config_space[] is going away.

No functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c
index 95e288327e45..db133cbde761 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_6_ppt.c
@@ -2947,13 +2947,13 @@ static ssize_t smu_v13_0_6_get_gpu_metrics(struct smu_context *smu, void **table
 
 static void smu_v13_0_6_restore_pci_config(struct smu_context *smu)
 {
-	struct amdgpu_device *adev = smu->adev;
+	struct pci_dev *pdev = smu->adev->pdev;
 	int i;
 
 	for (i = 0; i < 16; i++)
-		pci_write_config_dword(adev->pdev, i * 4,
-				       adev->pdev->saved_config_space[i]);
-	pci_restore_msi_state(adev->pdev);
+		pci_write_config_dword(pdev, i * 4,
+				       pci_saved_config_get_dword(pdev, i * 4));
+	pci_restore_msi_state(pdev);
 }
 
 static int smu_v13_0_6_mode2_reset(struct smu_context *smu)
-- 
2.98.0.rc1.299.g237ac43ce3-goog


