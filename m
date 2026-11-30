Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DFE0D606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 07:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ya6hLtAC
Received: by kanga.kvack.org (Postfix)
	id B1B406B05B0; Mon, 30 Nov 2026 02:49:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ACB566B05B1; Mon, 30 Nov 2026 02:49:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9C39A6B05B2; Mon, 30 Nov 2026 02:49:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6D14D6B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:49:26 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BCEE3140930
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:49:23 +0000 (UTC)
X-FDA: 85491010206.20.5519C9D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 2EE9F80002
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:49:22 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ya6hLtAC;
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796024962;
	b=qBDCNvRzBsOhztCoMgTvn1EtopkTE2qBNUx7FKit8DURqWzyAr/Zi2ZU5AkUBWtSuZcrBq
	yywljVR+ZMdLVJSMwb2tDj7681qCAD2B2sWqD8l9cQkKloojyPjCmvUba50hArdWjKg7wy
	bbh9S/aHRjrljVaUFSrE/F2rEtaNF9I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796024962;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=itMvXpZARcxMn2QYKFtNxNrfB0jquHmLMeQh0Bf1orQ=;
	b=WgugtIrrO+f3/HwBaropQ0Qp2tEiPyZhzS+LdIwWjz8XUfpvCXVClrOBTKWAoKh6ndMw/1
	PysWcMEVEEfnJtTwkYg/LkxcHp8Sfm1AoeEFSerpE8gwQTILlfq9f0UgLg2+upn+/JTzq8
	KItlUM7dvJMlKigBQnqIs2QiVTsYgfw=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Ya6hLtAC;
	spf=pass (imf30.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4D53D43231;
	Mon, 30 Nov 2026 07:49:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40DAE1F000C1;
	Mon, 30 Nov 2026 07:49:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796024960;
	bh=itMvXpZARcxMn2QYKFtNxNrfB0jquHmLMeQh0Bf1orQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ya6hLtACenEG0Oz51q9epKD/pCwo1Knnpy2yBX/UxAWoYIyUrXS1kjTyCu2EYSsBd
	 +I3ZLD41sEO16Cq3rq4ZP73jui3HEqi9NnNqpi1/HgcMTyD/8n31euEUSMHU9dnsPJ
	 3HmFmQBcQkmFXOsbtWju8BYBUSjOYj1qPIUMapvqChpsLbggbga0aJKp/k3BO+xw5W
	 6ShHoTjktEdUoA5iQnyXXV2mGms3GqY50W8WbrT0JLIQ0upZ9OQhIt16p6jrnSI5FG
	 CptCwEIxrbWr/1gRmnR/t5tqwTAQ4b9agRwK0PyK4gEzLE6prH9stExqrj7JGTZn+N
	 AOe2VjcDiDevQ==
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	David Hildenbrand <david@kernel.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] mm, kho: count KHO bootmem in CmaTotal and in zoneinfo's cma
Date: Mon, 30 Nov 2026 09:49:13 +0200
Message-ID: <179602494088.246013.16082861920715935273.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796006500.git.chris@chrisdown.name>
References: <cover.1796006500.git.chris@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 2EE9F80002
X-Rspam-User:
X-Stat-Signature: 91awqbs5pac6i91ah3kbdo91j8wrzoqy
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796024962-634998
X-HE-Meta: U2FsdGVkX1/AOgBPM1roMd1lrv/iz4W+yCMJIlSY3HJgyAdpUhXZ64ltBi03T3gMibHxfUB2VU5m/Bs4M3mUQ6814bLNEtSgtrJhsOFPMmT/WLf5UcZETbME9wlyUkeFj9y0/w+Jg5mTHyJIGwFB4gOHvK28skZvC5WtfgMaOnxEeb5ILWlfyXutWQ4lbBofNPef8iAKWlz20okrZKbb1yjGpSGxtubDopIdjfJIBvkZdHS2KcIWEI7zMSk6a5RG1KRmLN1tQDS2voWX1nLV+DfXb9AFEVL62A6eFjY0blTifPLnxycV6BYahwEgTkpTTsOT3QGUTruBsuWjPaXl4sbyFYw5LP35DsMiC8ByONQqYQJwHIWFcr+4ZkF08TvByZcfxMNMxxiXOSHCKuS6zFJjuvEDFdm/oh/kIoLB8SvuTakKX89gTgW3NsLF+hkDVDgQAr8gvk2HOG/RpMnkugGjenyJHg1I1NgtSP9fajFm+0vzCXIEXmhIRm149teev5mRN4sc1KnIRcrwxG4CfFKc7NkMiglYYHU5YFqURZ4JH46LLq09+pE7k+ZjYiXVhbYTiNLI9jNFiZfeACRoEkc5VWooSjXh0YAnsad21/uL9cJ4mNX6VcjuPsJtBbRZj4L1wzmau5ZFLosDQ5Yt+UhaULF1UeaR9uDyFAnRZAjbXYp1yETRfyJk8HARZ7MNBpytYdJq1rdUhp1Kv14q3EWJOlXqJrs2t0a+HJrUU+/31bLIheWz4npVy8HX9r67FZ+o5fZtcOGYUC1CMk3orrk7McDbUdGqPZnjH+UJJ4aypFGPXdq2SIOW3qZdHWrihJSthTEd7jo6Q/aZ+7Xe2BqxOLCPmMK0LTFhZx0ow2eR3Vn/vDdOZWsmHsK1/rlFUquRSWpkl+ib16qqjsi6e2JEFE5I50I+Ve+sunDPfO45CabxINNHdoMbMwZV5SPNtpirj4FSLGBbYfqmumw
 rpWaOwE7
 1WcFnvLDogd6sBIPyfJKt6FLZqrf6hOEXBHwLD8MDUPBEdsBChGGM+EUqizyfel8agEqKMQxF9xwp7DTeQ8jkq5OZfSahsuLOXlCXMm+pP6XlG92Q6nwxAYKqxE29QVRgoFSsIyNBesM/yGbM8pZxaRRFjcvehZ8IE0v30WMmEivVLJx+NrtCPC4dtgfl3crDXw8JyQE/BK0ihxYYoVI9iF/cv0p4bqC52T2rZKkHPmO764my5SMrd0rfK6FcCSXY6P5LLdEaWIP9w8TrZwSzLEqFSTMNEeSE5eFMqvGcmhJYaH+cb+bGAw1/nTDdDXm68Lmhq12O+BvLUaiSTBdcDcV965ssrF1L+n3padiNgemu2yiEXc+FG3CDT3Sk/cwotY1Wuv/HDkpwyx1d73Glu72ErRr3l8Rbt5KF4CAkDiKBZtBJYPUGzUh43rmHYUxs22qU2roXl79vu9XuMlpkrds4Qw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

On Sun, 29 Nov 2026 20:19:22 -0800, Chris Down wrote:
> KHO bootmem is handed to the buddy allocator in MIGRATE_CMA pageblocks,
> so its free pages show up in CmaFree, but two of the CMA counters leave
> it out. CmaTotal in /proc/meminfo never includes it, and the cma line in
> /proc/zoneinfo includes it after a cold boot but goes to 0 after a KHO
> kexec.
> 
> Patch 1 counts bootmem in zone->cma_pages after a KHO kexec, as
> kho_init() already does on a cold boot. Patch 2 then adds bootmem to
> totalcma_pages after both kinds of boot.
> 
> [...]

Applied to liveupdate-7.5 branch of liveupdate/linux.git tree, thanks!

[1/2] kho: count bootmem in zoneinfo's cma after a KHO kexec
      commit: 87e70b5804ca0a315fd9f1539eff7f3d09a02674
[2/2] kho: count bootmem in CmaTotal
      commit: 0ec4b690e8cd27e58764892d8889f0046fdb3bd1

tree: https://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux
branch: liveupdate-7.5

--
Sincerely yours,
Mike.


