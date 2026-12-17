Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10829606A327
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 01:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b8WVFQAa
Received: by kanga.kvack.org (Postfix)
	id 74B616B00EF; Wed, 16 Dec 2026 20:23:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6FBF26B05B1; Wed, 16 Dec 2026 20:23:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 611EB6B05B2; Wed, 16 Dec 2026 20:23:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0524A6B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 20:23:22 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 823CDA6957
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:23:22 +0000 (UTC)
X-FDA: 85551727044.05.3FCCFAA
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by imf29.hostedemail.com (Postfix) with ESMTP id D7FE312000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 01:23:20 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=b8WVFQAa;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf29.hostedemail.com: domain of 3hzkjawYKCOYIdIOQVOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--avagin.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=3hzkjawYKCOYIdIOQVOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--avagin.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797470601;
	b=IAZx/fKX+tJBDVpw2YBFE0tNsVrw16znr2rhAOL4a3iUwd5UahAta6x2iEd5bbvcyA/Ql7
	6+OfxrugDGJqgz7kmvc6iZ0x3iCyC7HeMlc3UQxODej5v2K5U8Ym+gc4V5zGQoAJCMW53M
	RT8QNXkCrko4jKzM8LDF2UdUzTpYDsE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797470601;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=H42VQCdiNXWzywd0xB78hLHSvRDXwXfwdUeeSXJwsRM=;
	b=KjWINPEIRIa9VUwNGlme/ad0zljLECE5uV4XZj4DTSMczZQhBQpT6IpwDqZ/BGEQpKFzsD
	uVBYVrZsFVkrj3GsEbMzNDer1CQQjl4JnidUvFYD8nQ/MGPU7xtnHvrQH4s3wtrHv7smhZ
	OR3trlMKQDJ5UZ0Q6a/dBnqUR+LMSWs=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=b8WVFQAa;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf29.hostedemail.com: domain of 3hzkjawYKCOYIdIOQVOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--avagin.bounces.google.com designates 209.85.167.198 as permitted sender) smtp.mailfrom=3hzkjawYKCOYIdIOQVOWWOTM.KWUTQVcf-UUSdIKS.WZO@flex--avagin.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57f046962e9so152929b6e.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797470600; x=1798075400; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H42VQCdiNXWzywd0xB78hLHSvRDXwXfwdUeeSXJwsRM=;
        b=b8WVFQAajw6c4k3OmMjochHtsffjAbdDL/SnxT/ltDBPjaHBk+Au7Htd5C1vU8ygNA
         k3/XGGCzS2SgLcIOTueBReclFJbbmeiOZgFgHcCiNL/SpMR95JBH2cedLEd9SWLt0ixY
         clBahHNtqeSXc8rcH7FhAe4eidG+SF7n31qvSkxsx4+hq4HPdobbEpwgvbxuPRXZqGzs
         vMzi5SgnkFeC4Q9h6gmN0xH/2rxSAFBNPbf4V3BtNc+2OHV/UXAGKVUqQhsU2r3loLFi
         jqUrLsc+qbjuccygSgb7TeIcxpjDbJH1U066CXbN+5A6Rh3vLb5Ot//t7ZNZisOTCN0e
         K63g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470600; x=1798075400;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H42VQCdiNXWzywd0xB78hLHSvRDXwXfwdUeeSXJwsRM=;
        b=KDbIBd19xWqyAvnh9YDg/Z6bSJzC3Efe5KuC6WOZJEJfhwkQzJmGsnmar4B0Bw5bkS
         4xKRwluqYRr0iliFiyCzvUwaQ5hiAhUMad2fEXLgyPQtT3HFsL7xw8vSSBqQlmrTDSzk
         9f0F30+zqh/JJkH/UC1DhtpY4c06OVmTBe4ejpO6g8hbowbrE6S2/XK3zAb8Csaj29h9
         JebqtSHfWvN1QCUNZxpC7helUULLnpaVve+yTqL6hx38X2OTeSYuLCkLWrO1p6dZMjku
         se3IwJPJARoKV8hi38Kdeu++8GhZljlgl86yFRvjc/gpR1kzPGBoRPouKZl83UEKpmGK
         Uv1Q==
X-Forwarded-Encrypted: i=1; AL+hErGe3AtuL73C7UVwP5WYtq5PiMWbDEMBgKlSJEGkbpsdfEVq3mIP4qdHnWDMHuvTOBfRSKPydSeoMw==@kvack.org
X-Gm-Message-State: AB4q+uHcSvL2+t7J8On3+rE7yXttCX5riItW91hZTT/t/xIajJXo8Ulr
	qj2SJrJ2r0lFXlA/ry5EptRnPndTHaonzUjoFFB2QzCxsZBA8BQoe3kmQSacDcum3jXaOPYZl4N
	B9lMt+g==
X-Received: from iobl3.prod.google.com ([2002:a05:6602:28c3:b0:9ea:223a:6eb3])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:318b:b0:57d:108f:2461
 with SMTP id 5614622812f47-58272db3fffmr158058b6e.30.1797470599515; Wed, 16
 Dec 2026 17:23:19 -0800 (PST)
Date: Thu, 17 Dec 2026 01:23:03 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217012307.1618576-1-avagin@google.com>
Subject: [PATCH v3 0/3] selftests/mm: a few minor fixes in soft-dirty and
 mremap tests
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: bbohqdnefutqgq4is5qyzpeemneksejz
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: D7FE312000E
X-HE-Tag: 1797470600-390202
X-HE-Meta: U2FsdGVkX19jy0DfVLvF7ZADnvx+2+kbpdO5fJ5fHgUH5fcVTWy96LzN2D8ntKug2sCGxpEnAsgxfYmf2HG9YJMwWxgVYMIsDPnnR2ImH5IHGpCaEMQp1qU8c/wvzPPxPHBi2rLdy9ymZ0+3fs/eKOYDUYLBYOy11hMDlt0+qg+Mixc9yDnvbiOVjhOhkhT8BKEQzRyUJPrfTs+6KBU4umRuWRquZTSYhrLuoZbuwZhGsr5oyNyXv7L1BMspQv8ipVz2ifQQoqtL2adgKY9d8yV1iLJGkJNL6n9GAAhiVo3TLgT8SWhIjU+tOW/MHbt8vGCI74+GEEmmJRDhM+ZOJ6cARzBdRx0L/SHFNy4qHQkjD3W1c2QOygn3xrSCvNhUbgmqI9qFD7ma+DxG5dCrMjzmFjtOy+bt1kmW1S+53HtGrHQduzwh21rDJDLAthkU6HoIfdvsNTa2hm1s6q8kWeZVhtbC5ZZ5zwbNeMCE8JaAFVquIpcGOYEkkblolNOKPn0aC8/vDQpI/2dTy09hxfr01yR62FIEhMH5OVi/EwY9Z0D6CBbEApX8PRVDRZT14m4vrGSP/02aQxQQgpyxtYjVrU4aomkggNeiyyEivHyqXNqxp4T3Q2C0cWAcf1MvzJQSCDlkZXQ5NKcIvzpdc4BvrExxkXeVbmdgfhCarnjy+MWCZdOti+UsrUUZf7P+a0a0AYrc/ihfqfMahf2WTT8R4m0rBGocr9ZVQDRYWG6Hx070uHb8KPut4Ifpx8wBTOb+2TPkoHVRoTrj83VLEXMI4wcuqZvFXlaaDAVyedh/rmtSylr0bJ5ADu6N7Nww62uOIiMcVm05AkV/h06w0QhLtwifrgKAneF0wWVONvvcj7w1DhAw5mdjyLncb0KeVndrNrVp5D8oXuez/diwCzO9Hhb6CzVLThMFQ3L47x9pGciTSm1e1BUJHpevAWP5xrqsWG7DGCGooui7z6+
 AzeqBnWd
 F/vNwNwjBQNvRw/ZUiJWsJ9ntpW0BX9ewF9KYYC8crRPcBIZqahgDKnwhs3VTxNQa2RC7pgabi/rEVVTSl8vwaqaiCOGXjPVmcGALchkUaVVGhPw+2WpIzUuWiiBtHJvPMJ11beOlL8nSI0ftxZEC15vNeX71BdA7tfKvMWS+hmMX2xbcnVqRBuHK/P2DK6oey72LKT+mtvQXdy0tZouXTjEQoHixl6kJTi2EToAdwJ0dYklfgrifB8KRhqIPsb7fbCvmPxlqIzN3ShigW/WvdzSX4SObmIXZ1xbaS6FOG+nsJXWr8tK2zXGN+2BU3ju7cZ6ufZWaxUsRxJQnVcf5uq5RkDoHc49sDTEMUYijJoUvLqEKQ5PAnkonY4Ejj8uFSbRrMljriMA7fkS3PeQ7CocpVfODQSt1rJ8NOn9e63AAi0B/8kzjLgAh7kmbrJi7wPIq/jVfA1gNVdOv+tmLICgk2ZCOFr75k3bNzr7Xetn0tQ5ypl2OwQg/nQnqrQPP5maCU4uWzL6Vnfl/j+lXXaWISvkL83yDc8unbclNDcxMnG9Ks2UFFR0ZEOGLcJNCVIUMbp+7us903koqraSGpaRfoRPvotAbsJLQJE+qdLN6DHUFhxTU4vKEqIFNK9nlRnztU5epLEe2tN0WIDbdFsd09KAuvimj87IxZuJULJ/7APYPHZjkOajAAvGjmyrAAQ7D42AFYdgnv8Fx0YKJ44HCX5xifLXQQvbgpC9J8h38xvsTpSTykSdpLoP2+ugX3Of5UG81d8KF98ZfxhVEPQM6BZBcUhv9eqRRuXLrZZMIcVKBhnFSC+Y5P8ssV+8qymnQIT7v+gU359+kIQyPa5awJaJ72O4GXDa2VAIRAHykDsRZTlg4eMqWBTjr94szoq+czdXCTbWyO+TAB40hER0LUztBaGy5VjhxFcxOfOT1LLpiwxYklleDHyo4YvbO2HqBNEWfir5ezRUkH0LLoSBL3llH
 ZTbys5gA
 2W5yRv3DpgDk6SMJFNvH/Qf4TfkJY8l+hmrIbAQ4hMI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes three issues in the mm selftests:

- __get_smap_entry() only matches VMAs that start at the given address,
  so softdirty_supported() can fail to find the VmFlags of its test page
  if the page is merged with an adjacent VMA.

- map_fixed_noreplace and mremap_test don't build with older glibc
  (MAP_FIXED_NOREPLACE needs 2.28 and MREMAP_DONTUNMAP needs 2.32).

- madv_populate's test_softdirty() fails when THP is enabled and
  transparent_hugepage/use_zero_page is 0.

Changes in v3:
- In __get_smap_entry(), skip continuation chunks of lines longer than
  the buffer and also match the permissions field in VMA headers so
  split long file paths cannot be misparsed as a new VMA header
  (reported by Sashiko).

Changes in v2:
- Reworked __get_smap_entry() to find the VMA containing the
  given address instead of avoiding VMA merging in
  softdirty_supported() (suggested by David Hildenbrand).

v2: https://lore.kernel.org/all/20261214233158.1683994-1-avagin@google.com/
v1: https://lore.kernel.org/all/20261208234322.886919-1-avagin@google.com/

Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: linux-mm@kvack.org
Cc: linux-kselftest@vger.kernel.org

Andrei Vagin (3):
  selftests/mm: find the VMA containing an address in __get_smap_entry()
  selftests/mm: include linux/mman.h in map_fixed_noreplace and
    mremap_test
  selftests/mm: disable THP in madv_populate test_softdirty()

 tools/testing/selftests/mm/madv_populate.c    |  7 +++
 .../testing/selftests/mm/map_fixed_noreplace.c        |  1 +
 tools/testing/selftests/mm/mremap_test.c      |  1 +
 tools/testing/selftests/mm/vm_util.c          | 53 ++++++++++++-------
 4 files changed, 43 insertions(+), 19 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

