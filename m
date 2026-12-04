Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BDC22606A32D
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 06:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=g0wiIOnJ;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=W4Y1bjP5
Received: by kanga.kvack.org (Postfix)
	id E42456B05C1; Fri,  4 Dec 2026 01:37:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DF3456B05C2; Fri,  4 Dec 2026 01:37:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE1A86B05C3; Fri,  4 Dec 2026 01:37:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id AC2DD6B05C1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:37:08 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 48311402A1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:37:08 +0000 (UTC)
X-FDA: 85505343336.11.7105F09
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	by imf22.hostedemail.com (Postfix) with ESMTP id 21290C0003
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 06:37:04 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=g0wiIOnJ;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=W4Y1bjP5;
	dmarc=pass (policy=none) header.from=skku.edu;
	spf=pass (imf22.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.16 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796366226;
	b=4xDTP5XZ0TiqaYnQv8W9Tzsc6llev53FLLJRfgFig9HH1baU0S14vV2vP/RjKNbmQsnybj
	ze/sgSJa8YOLaT3LES/Q+ZTQHXjXMnw7vmGQ0z9R2jOl8feNar4X6kzqaQ8iYiTLe5qFfu
	nLio6CJkXoeitm939j9Uv5cj2VJdsjo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796366226;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=UETvF/EXqReABm5WwmMtwO4KVKIakGrN2jO+esD5QFA=;
	b=edGQMvyoUb1vkLmhSc9MGEbM4i39RLA+3o4OYOUkoC7mi1VeexZ8RFRFzbehuTb2KYkOEd
	+JsTibd7BiLygmwEP40owcbtD2Z2/xF1Hps0AjMHi3s84Lgz6SyP0GSSxJGb4hp9Yx1xLm
	yxuyRq3uRzqYuWoYKwBSmAjnyqMv6tc=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=worksmobile.com header.s=s20171120 header.b=g0wiIOnJ;
	dkim=pass header.d=skku.edu header.s=naverworks header.b=W4Y1bjP5;
	dmarc=pass (policy=none) header.from=skku.edu;
	spf=pass (imf22.hostedemail.com: domain of kyuwon.cho@skku.edu designates 125.209.209.16 as permitted sender) smtp.mailfrom=kyuwon.cho@skku.edu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366220;
	bh=P/LMss2UFjeqTLvT6kwXh3FpJn3t2xNzG0Obr3TPLEs=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=g0wiIOnJoQc96EsnvN3gbjuU+IAcDo6RvpFvSp42a3gyh3Lo4Ismknm+/aHbH8TR7
	 RfdmehxyOy1Wrl1+Wx79EyldsZQ5KZh3llqd8OPxZ0TRrvWOsegI+btS5F+YnyiUqT
	 u69ZjQGBC0UCBFdBOwZGvxPcWNJ9NF6bNA/vbLPoc7u8nVsoipjoFrlfp3zUEJb6hG
	 HW1frphQ4MaMkWHIea1LKc/FgJ+aJH6tAhGYDkTGeE2BymO7HZT50x6+WR76gr7ph8
	 qJ/XHHVnzsacrcWSN3nwizmv9heR9HU5uWxqbKaOmd+Y/rD6tj5aZ0e9tnTkwY2GrG
	 SKUKE2uNy6PRw==
Received: from kr1-hmac-real-5 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id o1k7zKUOQauWwtFT9j0LDg
  for <linux-mm@kvack.org>;
  Fri, 04 Dec 2026 06:37:00 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366220; bh=P/LMss2UFjeqTLvT6kwXh3FpJn3t2xNzG0Obr3TPLEs=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=W4Y1bjP5YTm6F/gEuL8vTwyG8VKX5O76SLkJMqQOCy/d83oK3e5D+xm7ixMtQCEQN
	 4c+zfOpBxM4Mh3QHvOZsao4m3Z3v1gENNML0iW3vmF8fvfogNu9iy9e4fcWBgitwMR
	 Ok/8EDhIGIoWhJSEQ4gIk3RzurgQgLQIo7BvQUC4Gpz4zkkoo10OnOtUbhV/CdauMp
	 fNRSQOt46bsiNHmL76mrRw6zF5sIht3Gw9QWM6rEDa/Oj0dMg2uOrnUb48IMRlKQOx
	 KiJZVc5d9g9+pNPWlMmnhbOwtcR3GOiTifroVNDNZ5eQLSbV7KhWK6chShr6fSfjWp
	 p0xwCtNhOusjA==
X-Session-ID: WNKCiSCuTv2uA5GETc-2iQ
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: edbqKqMlFqJZ+HmlKx2q+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id WNKCiSCuTv2uA5GETc-2iQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 06:36:59 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Quanmin Yan <yanquanmin1@huawei.com>,
	Aveline Noir <jm5905938@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: [PATCH v2 0/4] mm/damon/paddr: prevent address wrap in action walks
Date: Fri,  4 Dec 2026 15:36:55 +0900
Message-ID: <179636379461.1106205.17118044826561378975@skku.edu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: onicj5zhgyy6zwrki8m1fwmhr73s5uwq
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 21290C0003
X-HE-Tag: 1796366224-192646
X-HE-Meta: U2FsdGVkX1/andJrm63EBqiEqoavQa2JqduJMXOLDbdb8pz40n6pl4GAq/ABckSWyLPKN9xPEK7LE3FmD7e3WUReL6sokKNAojEn99aiTAaGpPS2Q3IzHSG1M24g+PtzZgWWH7ShzCbkOI5btIQfVzniDddGAUA1bGdabh6eIyo0XuAhBZZBnJI4r7pnwZtJ81RTqfvQlC4yBibbgSleYpsAYnW+Tj0DOSEcsv7QtPxA9eINdRRD9VlmlIqHXsymvseQbxzs/RYKwhFgmuZ2FoDk848X0KAq+LhGF0vM7FP6eaSaOli5bNBprxXthH8BknEJJSV29Fh04Bvvux24deGPpgq7WmnCkn36FHO2RLnn9tE7EJ/7djBp/rtPejbfCb07cUbAfuUA03Mrs20Zzzgeflxu6qS8s08lyf+VbbaMC7/QXRRK+ZT8Nn0AH78Vb5W2Lx5iD4YsUZKkEJmBasu28Iy2VomeIo81nXkS6impiEXIBqoM0pQIQoYpvodpc10NkKPLt4H8UiGCngdEbSuAJTfSh2WcDIb9spgYg4BROSJrSo1/t08hnbW5yN9X0ten14nyypA6Npz5viCGio9qVSskFJqMm35Cd1DGHfvZ3cE5w6wcflgrbHZKGLkU47iuYsA/RqIS4QmxHvLDYAyCHIfIgKO0ZG4rR4B3JxyQh95ggx28xClIntH0pLOUW8VdgA7qoVWytfJpbg1DswFmMy9u1fiSSKjoq2iRr+aKyjECh7aphq2OeTm/C9p4XQAog6RZX5E7sD1V90+H1wQiAzePd9cIATo8KYcfeckUsRL3IYA0DRyIex+tQ5Cb+X0ChfQE1j5KsRMckPMDomIBMdUMkdNWNs4nVE1Sr6Ej/aYEjVUSFozPSo3r/jT2BUtFEGaY0mqFi9AAvBoW1lTYifIV875KBnFnjO/Fc3zYS74gKTgDctUgxAQsF764xhifALr1aHe/CA3BTWT
 khP3JPJT
 aKxIiwzKgr8slKoGZVfLwo8+qP2D0W2hWwvPWlxfeQMKDJlUCf3I5RH9EwWxdDxY4nej22KSi7QJ51OC2EhREWuLFB+zAN5VJSB8KNV2yClMtYzg5B3bm2j4nl/77DDXldtLMMpEItaE+hJFDuNhM2Ue8XTL90NoJhfC4SJh7Ep3mimqEHxF2JAmr/LQqg2yL5iXSnIHuFYFCCS6dhndEdExB1uNlybWbHJjI3QghVrGc2ZU24jT6KOlQqMudDI5jjRrerwpVEaZsmFAe1OkHRHwMT5Dn0yAkxAJzfG1KmUhakjZteFXpajL2qNc2nwiK0Tm+spPN2MuEljaDg62TlmJXL+VU/CUNLEx8oS2HYIGHrpoNnLlocOR9kJiNPRPDhCW9PTR3f1dzICvqmkH3quZ5IrEAsWczvu1Y/CqcswMcJv/zwMWdKYi2GlL9t1oTpp4vc2S6kfywWuYN9MDh1l76XQSeZIJIyRH2qKf+/G+bsFhsaRTuBklAoIE1hSte4YK/8BnlYVGM+pJbA6lRGHwpt1nNs0Vq2bZ+oFgwws1kB17AA5d+dFgYpLJ/t6NELh8/p2asW0y/IADulwKsPrHxm6qodrTzFKFC+QBW2i6hesmQ1+bIyXMBK1csjrN2yQmzXuk3bIzXIAOdExiyinUb3LQszlDCgsHv4bjR5Uix7NcNpF2GyoTqPg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The four physical-address DAMOS action walks can wrap their cursor near
PHYS_ADDR_MAX and then scan almost the entire physical address space.
Split the fixes by introducing commit so each can be backported
independently. Each patch open-codes the saturating advance requested by
SJ Park and carries its own Fixes and stable tags.

The conversion-hoisting optimization from v1 is posted separately and is
not marked for stable.

---
Changes in v2:
- Split the four wrap sites into one fix per introducing commit, as
  requested by SJ Park.
- Use "size < end - addr ? addr + size : end" at each advance, without a
  helper.
- Move the unrelated endpoint-conversion optimization to a separate
  patch.

v1:
https://lore.kernel.org/all/179614474316.1073623.13833808548597202010@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

Kyuwon Cho (4):
  mm/damon/paddr: prevent address wrap in pageout walks
  mm/damon/paddr: prevent address wrap in LRU action walks
  mm/damon/paddr: prevent address wrap in migration walks
  mm/damon/paddr: prevent address wrap in stat walks

 mm/damon/paddr.c | 44 ++++++++++++++++++++++++++++++++------------
 1 file changed, 32 insertions(+), 12 deletions(-)

-- 
2.43.0


