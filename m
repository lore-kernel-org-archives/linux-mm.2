Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6E2A606A331
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 19:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=soleen.com header.i=@soleen.com header.a=rsa-sha256 header.s=google header.b=ITZYLvLT
Received: by kanga.kvack.org (Postfix)
	id D3B4D6B05B0; Mon, 30 Nov 2026 14:57:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CEC8D6B05B1; Mon, 30 Nov 2026 14:57:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C030A6B05B2; Mon, 30 Nov 2026 14:57:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4B3916B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 14:57:49 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DDBC7A8A28
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:57:48 +0000 (UTC)
X-FDA: 85492845816.04.3B683AF
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	by imf04.hostedemail.com (Postfix) with ESMTP id 2578240002
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 19:57:47 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=soleen.com header.s=google header.b=ITZYLvLT;
	dmarc=pass (policy=reject) header.from=soleen.com;
	spf=pass (imf04.hostedemail.com: domain of pasha.tatashin@soleen.com designates 209.85.128.180 as permitted sender) smtp.mailfrom=pasha.tatashin@soleen.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796068667;
	b=rMGQOFzzh+v385X3DKJHeJqAqNMeGrWdpVhjdeF7p1uUf0fHMhlZ/aB7ILoTxoiiArDhau
	T7VNUIlYEzgqbD2+O7IikahVRyp7vKpzBOfbp1/D9Ir5ig083NeHBpDahJ0oL5TWRzs/YY
	5PbMkQ7804mZBnSxkdjhiAeDIYCIn0k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796068667;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=Y9p5r9gXYZMiq8dC4s4XX0VupCtKHljZzkUKsKxNTac=;
	b=XCwn/RGRMoheap/mQT+mfnlN7WXMUwUY5Yc22Ph8yBjAHy0c9euPKMETQWHfPNx8AROP4F
	Zgw510cvZUV3V0OWFJ8xsocAWNgt1hxQfwgwaBb7WEJ8TNmiCI+ZUb84cFq3NU0Uw1PM/w
	a1aNLYNT5DO4TIHPDctFz1oTGuH/5Fk=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=soleen.com header.s=google header.b=ITZYLvLT;
	dmarc=pass (policy=reject) header.from=soleen.com;
	spf=pass (imf04.hostedemail.com: domain of pasha.tatashin@soleen.com designates 209.85.128.180 as permitted sender) smtp.mailfrom=pasha.tatashin@soleen.com
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4e04eda5aso80282487b3.1
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=soleen.com; s=google; t=1796068666; x=1796673466; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y9p5r9gXYZMiq8dC4s4XX0VupCtKHljZzkUKsKxNTac=;
        b=ITZYLvLTdbAN4l7tF1DSrSMdfyc2my7C6wfPYM+nnrA/oJWSTph87j9xebvxRZ0R7q
         qCkgLGJPMwPouRWKLd3T0nCBLQCmVuCBy0g5CUXZRL5rx7TuWCC1rNp+Q2/kzHtkzIZm
         h4JmCzFCkvH/7zlF8kcl266iCg1YLKheUN+x4P1T+Nj07S8Id20SaaGSm7xSx7ZY7RLk
         mIRhvUDSoVpiT+y44ZSTZHD5Pz7wjn+pfCl2eHLxu1e7shSpYMUub8GDefI7YNt70bz4
         NolRg55Ce+e2az9gWREtZCjMfO/maH1cA9PpSzubKIRt2aoVVM950bTd65/aKkgPnh6W
         70NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068666; x=1796673466;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y9p5r9gXYZMiq8dC4s4XX0VupCtKHljZzkUKsKxNTac=;
        b=1UWfuyPfd2tS6y5REl8vmst2L4+fG4cuNHrzxpy/8HUnVRUn+DHhjCff0Xec3lylO+
         eQ7rwpISGIPrw0FDyF69mX1njKGpxrStCGdpduTOrL9JuzsBECvIu54Tyvep8Xcq6IxB
         /MBZCiX9EOZxzAR7ByAiQgb4ED+T6ZvisCIEmI4vUqFBDnzGdqQD8JMVFTZ88i435VDG
         0G261gM+PwTBqOSvjScC2lCcamRwxhXxx3iEPm94zFf7grZGDTTlrxb7uZDfAHeb74K9
         IGnsZKpSZ3HHSKZk6klHUSwQ8A5xIK9PDhZzMagSseB1X20Gk3jJkYGHgDkafQzx0LOk
         gJ+Q==
X-Forwarded-Encrypted: i=1; AL+hErEv92DJgBhSLIrd/DTM4oEaUEUNcSrCwmBvBrIoIv34NmxZDoV9QZxwcP1OUyG52BsBKlRAN2oobw==@kvack.org
X-Gm-Message-State: APuU4Z+EJXCNYDpaAUcmMjn2yp1p7p+NlMCgRj5gLhzLP25kCBbiWvi3
	fHZekCu3w3oNmubcOCqvx81KF3+u9+KM7x3/nx7KXBHf+t3mOKWgEueZBHTKkwv8LWg=
X-Gm-Gg: AZFdTZcWdv2qNUxLBbnxwm2WIrbe58Hb7G4cAG/5nIrzskXRmUg/dE1U31jwC3dYGPn
	SvgVGyR4UfIFRKcQhclaXg8L9VXyfstVvf70b79XfHuWiBc2QX09L3aBFaFH/lFp1QqoRJHEv+W
	sAWIxNiJ76bE6rOk+Pe3Ql0q5gcLmq08dLOX6JJj7xwMo2yN4kP1Ls1VNIysUnurJ0SSq8PgD6f
	ZOppxaqNA354sbbYjBCTVrMXHpfX+RHuWg7iaTN2TlOjcOoERC1sSenZW/rwmHXwfpkQb1uOG+o
	8VMVfmrl9dMbvCu30c+OwdY1VLf9jQJXxJ8K4ohL4F2V6LHezryWeCegvApVbpY1Svtnp5Ko+yu
	KWjF5esF4WWtQC80JPb1Q22VBUBKqT5CqzyiZGkhh7ig7Q1dSi8XFeNGFdX4yFa6h2n94ixOwav
	1xnfIFAC+lEnx37hAp3/4A8PSb6xJwxdW28PYLZ6AQ/WBKVPRUl9ioSdognC+wVGpJpKsDEspgA
	jj9QQHqe4qbAQ82Xgkh4TZk9abVH0mXDwEwv+cJu/UlnWV9/YtczWYDVR2VqTEVVSB6EYSdNcVB
	a3audhieDlZDAFgZ7mZSYl3jRxV/JFbZ0ASnU7MzDeFX4We9ep3T7m4nJrVTMd72o4WifJ1f6nt
	sUyYEnttdilYfNhTwOLKhp5nh13c90zeR/fstYqJiwBsfuBIttxcz
X-Received: by 2002:a05:690e:134a:b0:67e:64ae:90be with SMTP id 956f58d0204a3-67e64ae970dmr7566059d50.66.1796068666018;
        Mon, 30 Nov 2026 11:57:46 -0800 (PST)
Received: from soleen.c.googlers.com.com (57.233.150.34.bc.googleusercontent.com. [34.150.233.57])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df31fa545sm15766501d50.2.2026.11.30.11.57.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 11:57:45 -0800 (PST)
From: Pasha Tatashin <pasha.tatashin@soleen.com>
To: rppt@kernel.org,
	linux-pci@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	pasha.tatashin@soleen.com,
	dmatlack@google.com,
	kexec@lists.infradead.org,
	pratyush@kernel.org
Subject: [PATCH] MAINTAINERS: add irc channel for live update and kexec
Date: Mon, 30 Nov 2026 14:57:43 -0500
Message-ID: <20261130195743.2953832-1-pasha.tatashin@soleen.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspamd-Queue-Id: 2578240002
X-Rspam-User:
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 1tgqygb6j9ayhztqy9xrqzxobgsdxsfx
X-HE-Tag: 1796068666-671500
X-HE-Meta: U2FsdGVkX1/riNTaukSWgFBSvXLNonCmr8MYRldIJMg2ydhHe/iEhDDfXVbcpIYRtib8iHoujjx3NRgYHuOOjr61L2GnUUobhwoho0AtnC3ESy+NHbQ2IMvsAJGMeRkTQ8Ny1AOpqmPwTj9aKF366XJZSmwX9NdoRzo2ValRQnqY2xdt21cnNJZecdOi9DzD0zhhWid5IJtbWAAL8Zm8Jx9hZwND9ptdFacxX+BjaEMz37N+gclSpcFYOsSHIy14mnmWYWJjfHqS/+jg5JvGPe1C4opqZ7C7yREfthaVYDuTxVaQw4YCA2NZk+W8tLAnK/nTcT+ltpmVqLU7T6z87YeDV5veMoSinlhGsSXvhB1KMx8i+E+WUO4oGCFDoZXhC9E8GM/B8KWbB7xx1dqJQbhn25ydb9Bv+ntT74cwWZRfODtO8dSTTiogBtQIUwTzcCWCktN1vlvbj14szr/JkD4a8jvYfqamyyoignyM4EJPHypGzJub/cE3nFZohEwrk5IMmSEtD+EuV1V/C/hVUfsFZs8G6S1itBNJ4Ja2FGYOR7TdhbwXovxnudVYmI2OFcqhIYrXJpy/1yZnV77hiDHyfV7umWljQU57oTtWHS0GK60uAUWufKeQpHN1CAf52eEbdFkgosvYJcHE0YCuRn8GFDchOu3iXGqEj7wkLT73S/SSCiVvyvTyn4JpyaP+yPYyFDkNJedh04kyn+MV/r6M1gHwAFeOFcm9utkCJYt8jThArNkEVOQa+fshEiwRx4uQR/wGjhfAsaC6KDKbLmUP/DAGnIKzzCA7dbCa1WUS0X/q9doyG4Hdcf13Ca8uMqANKd6lORI+EXPegq/pZWVhgf+pK1UCqZ9Kc1Crf4Fuuk5Bv8Qcf33LD2q8wFqy83nYVUcEbYJeTGOTo7mUrHUFDMxC/jhVMj4yLgeIQbV5+sVTe6FobZAxvQogeKZPfk44DZvBZKtJG7xzM/v
 zaq14h0h
 LbTUQuMhwEI/WPt4oygtO9y92JO3jxxNlIaHwf/goZduu6MkjDDXol27VQXIZEXE3R75PMtQpaC6Z2BulC6SgMb+ZTrg9o6lAmfl3paUNfREwlTfIohxtzcyLGabVKPSxjaJTO7RdilLHeMjtwa+VkAH2xRpSx/Sh+jHfr4DecK8JvfYarqr5XYlo2WLFCt8ATjK+7Q9DD6+x8iEXzEdFHfp8plhiCxRdEDMqNNHlSZIoAQHv9Bxv0AZChb35yQ5OPAa+a6akG6utuy7gqMcFKx8O6JNO4h+2v9P7AWL4O0GcDEbuo7faPQo2Pt9TjM6SuVaA7kNFuTenEGDo1nIKE7B3PjayARcsRBJbn2za7wVk8MAq7nEYM+7nN+tKxsiobG1aDMYe1FX8kFbpsgR9Dv4/jONWHMFctCrXmy4WwO+hAn/8BtGA4vwni3pNLwJ7560Qaxerz/1pFh47kmh/R5cKoQGWF7UAEJDSj5Xr8ImGhDlvZ14WQ4JQ8BX9/iCFnGVTqRGlgWPa/Ihs2EYyUvmaxxdhljR87AiCYd8MeAqLl11vfMQtfZ6qx0d7oyvSvBfeBW594Tg4Nmle8fPfMjMKLCb0wQn6QSqXY+AuxLe+QfQQDTfTk71JO4gQpvNzEsChGAA65CXSpMkYEG6cVjBjbDG6AHEETabVUBd91nHPgt8EA/ot14orf4avwFWvCfLs1vzqMv7tJxlmPEXi9hO/lpdfm48+ZF7vUBESxxBL/LR/Ve6S/+CercCVi9MoJMotK7Z8c+3EIK2fMXMI3gAzRA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the #liveupdate irc channel (irc://irc.oftc.net/liveupdate) to the
MAINTAINERS entries for KDUMP, KEXEC, KHO, LIVE UPDATE, and PCI LIVE
UPDATE.

This came out of a discussion at the Live Update upstream meeting to
help sync the Live Update roadmap.

Signed-off-by: Pasha Tatashin <pasha.tatashin@soleen.com>
---
 MAINTAINERS | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 1572f6c905aa..61d85c2a7831 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14418,6 +14418,7 @@ M:	Pratyush Yadav <pratyush@kernel.org>
 R:	Dave Young <ruirui.yang@linux.dev>
 L:	kexec@lists.infradead.org
 S:	Maintained
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	Documentation/admin-guide/kdump/
 F:	fs/proc/vmcore.c
@@ -14764,6 +14765,7 @@ M:	Pasha Tatashin <pasha.tatashin@soleen.com>
 M:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
 W:	http://kernel.org/pub/linux/utils/kernel/kexec/
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	include/linux/kexec.h
 F:	include/uapi/linux/kexec.h
@@ -14777,6 +14779,7 @@ R:	Alexander Graf <graf@amazon.com>
 L:	kexec@lists.infradead.org
 L:	linux-mm@kvack.org
 S:	Maintained
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	Documentation/admin-guide/mm/kho.rst
 F:	Documentation/core-api/kho/*
@@ -15522,6 +15525,7 @@ M:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
 L:	linux-kernel@vger.kernel.org
 S:	Maintained
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	Documentation/core-api/liveupdate.rst
 F:	Documentation/mm/memfd_preservation.rst
@@ -21553,6 +21557,7 @@ R:	Pratyush Yadav <pratyush@kernel.org>
 L:	kexec@lists.infradead.org
 L:	linux-pci@vger.kernel.org
 S:	Maintained
+C:	irc://irc.oftc.net/liveupdate
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
 F:	Documentation/PCI/liveupdate.rst
 F:	drivers/pci/liveupdate.c
-- 
2.56.1.839.g22a8290db9-goog


