Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96D7F606A321
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 23:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j6GsSQSZ
Received: by kanga.kvack.org (Postfix)
	id 81E5A6B05CE; Mon, 14 Dec 2026 18:32:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F5D56B05CF; Mon, 14 Dec 2026 18:32:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 733416B05D0; Mon, 14 Dec 2026 18:32:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 48D446B05CE
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:32:11 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D47211A03BB
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:32:10 +0000 (UTC)
X-FDA: 85544189220.21.67247E3
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	by imf28.hostedemail.com (Postfix) with ESMTP id 2DF30C0017
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 23:32:09 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=j6GsSQSZ;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf28.hostedemail.com: domain of 3d3wgawYKCFIuFu02708805y.w86527EH-664Fuw4.8B0@flex--avagin.bounces.google.com designates 209.85.210.69 as permitted sender) smtp.mailfrom=3d3wgawYKCFIuFu02708805y.w86527EH-664Fuw4.8B0@flex--avagin.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797291129;
	b=MRBsKtUVuU2iwD5HnMtAl0W3lkn8Rnc1XL58eLC06mlR6R4Fz3yall96ctKrPvEyKnek7T
	F42C6JiXWM0qmS1218n5pQgkdIL1/7QaWJNu2nB5UnnyyZwv9f0qfdOiVRw/JnLmGePegQ
	YDojBmd2bw2CiHytfb5yUgrDuYt68U8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797291129;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=5TyPFWOI9ILZP7baIt5X9Jhua0h4vHAbeZbY5TcGmjA=;
	b=Ygf450EG7TAK4SwSLyZMPu0nzNTiJ8Pf+2ttF+efOtO6BxygR2IcHYrWMxhW5kQbymWF33
	a4A42s2TRcFiq6mxS3+XRmcU3dhqQFwe3LaKWfnvt+iw41YPstlyc/8ooZIqw+rNakKVWA
	7CU+EtUoWJv7uWpYhaZLHq8++LPsTj0=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=j6GsSQSZ;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf28.hostedemail.com: domain of 3d3wgawYKCFIuFu02708805y.w86527EH-664Fuw4.8B0@flex--avagin.bounces.google.com designates 209.85.210.69 as permitted sender) smtp.mailfrom=3d3wgawYKCFIuFu02708805y.w86527EH-664Fuw4.8B0@flex--avagin.bounces.google.com
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8651b60905fso69961a34.3
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291128; x=1797895928; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5TyPFWOI9ILZP7baIt5X9Jhua0h4vHAbeZbY5TcGmjA=;
        b=j6GsSQSZwkOvJIRKb5HwJKAVpLQ8SU0IA1NsDXY7OT0ZHhnNPT0IAS5Cx3neJJeN0F
         rYeib+IsVB0Nt79wfRHXG1bt4F8PFnFa4VSmdHXTqFumSS0VdUOiYJxyee5tOW8TdRqz
         RkedFU8tLVYe0s9OMlUqlYpLxFaicGyX60oFpgE3AW36UXcx1EkjJVXQurRqFhnnZepp
         lSCUI3RcT8ObJlkbIrC5sxkzxLv6mOQ8E/IOdg2BSv8hrIyAsGPk786KJS7wc/vBaj5J
         wnLJ9tfGprr1T9Sh+aWxJRoOpVxZUu4ko0qkKrT3uvhFvo+JtPTX9vuF8iDJCzT8NP6E
         jIAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291128; x=1797895928;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5TyPFWOI9ILZP7baIt5X9Jhua0h4vHAbeZbY5TcGmjA=;
        b=yYt/oddkYNx3/yBdcO4uXNxXyKVKq288QrEYk0j9sEX9fgvj7npXGbh5EfKuz+k+44
         NGYOupDxPr25ic5lBTuPhisbz9ibDIyiBxSw8VN2wF3dSLSF2lXbxzVn/IcIAWL+IVVV
         ysGpkgFpfEhBVqtpjzGUYyzS7zHDWu1dBWwxfhXTqDZMBHGxpsq8t5KODnv7TqM6cZfv
         iFr5JUCWurrV1g3c1KV9y03zUEQpL7EM8UdjZQPaju3JWr8raafaQlpHdFFjwHIA8HO0
         xudORsPWhwYqy8GKU+9HSe4oUp53qK0X4IaeDJ4IS9thIgPLK2vseUcPT/iPwy9DA2Sq
         Al5w==
X-Forwarded-Encrypted: i=1; AL+hErHy/FgxuXpmqcYGQF1lbEGn8BkEjbh4PfAd2jcArruWQ2FIujIlNpchQhGfbmqBWv3FCu/NDzAa2Q==@kvack.org
X-Gm-Message-State: APuU4Z8c06bHo5FWAzmev9/iqQhEjp20US6X9Q8tyGKIlmlTth4WpKPz
	KUf4NT0H3XYtb2XjtCPlieSjbbqSNvg3PPnQEyRLpjMyjeOnVbWfJzd9K1+jCHgCURniDYiYx6D
	8CU4nQg==
X-Received: from ilmz6.prod.google.com ([2002:a92:da06:0:b0:552:f0ad:7d64])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:a756:10b0:716:caab:5347
 with SMTP id 006d021491bc7-71dfa2037a1mr190037eaf.75.1797291127800; Mon, 14
 Dec 2026 15:32:07 -0800 (PST)
Date: Mon, 14 Dec 2026 23:31:55 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233158.1683994-1-avagin@google.com>
Subject: [PATCH v2 0/3] selftests/mm: a few minor fixes in soft-dirty and
 mremap tests
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: csubtpymfsunzf67nyr6x4m4zsidiq4x
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 2DF30C0017
X-Rspamd-Server: rspam07
X-HE-Tag: 1797291129-183821
X-HE-Meta: U2FsdGVkX1/CNq+nYekMEoEPoCZu/4SyrawL4juY44yTzaq+D9aIo23KInLcJj97KF3aC1ZFt5gcZNx1/fPoZBVZ9pbin3dyV37Go+oxnj0tNh81v6LcLm6s4epMqhjdYUTHszFjja9BcTXlRk5Zf4VKEZl+QD8rhO751x6vqvL8upsQHqTRhXN5q0MFBcEOAxUkiTHmeJTeBJf7CmfRkS4F+C5hzdCabyXi4GOQ2e9bKJWDIy0vFo6O5sgG/td/eS4W6t2Ktknq0mjXKSKdjVbPXnTp30XjmYtehFaptuEosyAFdHWFG9ih8j933hUMMbQ/4SeszxBrmxu4Aqc7aeZj3SSCUPah17eljNsUE/jtXdumK+4frGFZMosONLtcc6FqwhZMLKirazwJwd63hrr0IkgZr1NF1v2m5jAWNYDMOkpIBpJQkl/eA9KahVmCXm56o9LrF3P0p+go/nCDwkSLU5B2EOKFmBE8g2J6jBxktaSvAUSLMMhF4XlV/NDmvUuVbz+DbYVggk6sn2VDOI0sAnTTjtJqM+ERxNVfjnYBczA29/ULldBb5ycyC0K6mwSMplN6b7M9T2Wze2OUWM0FR417XI6uTnXZE1SEz222untBBZs6ebtB6QGy/ZESyPh9BToUfSkfiCqpVE2D2zKE/tCuaoPIzaHzIqN8rzIGBM+9HbbsbBtkK6es4yYbJyOxUjO6Qc7b4cFLoq5n7gb0duxUHEcKdAzjOFvreMZxPKUBSXJEMAW6XYGyXj6jz5aV3uLd9F4Dv9hVc/df24ltVTaPaIBI8pj2dTmPeoGVa5dzqJmav7RiUYc1q2aNwF5Pa0/mc4bCMSd/UKG5hYpue9MXVqF3lkhJoGOTiL0MkC0QnIZDrpf8XTdMDts0TiEwNovg4vEIVv8At4R3PuJOLNj4iSWEdjs0h6YApPgVX6KKtJIn9ipvfcDQeklRkyd1oQK7tci+ic8NPGH
 niJELW6G
 xWSGEBeQIq249IqHMqJOP65aXjcq11/iIAIttI2+JxZr4T9mT/kwI3UsFNohQhkNPkbxdJCdy0qwx+88csqWtFaFmbjBDc07n9WHw1e50g2mCVaCmuxXVZOc68GlY1spgRwWIk+wg0/LnjwWD4IzjTmuVOHaELedRsLIwP3VNxvab+JOJMc1u7YOpM0OotWCRuGRw4Qz/jZaZPXNHw8mE6KW2xHYIUDthzoQyMwETdwF1YUx7MzMjNvE1pAEJ1v5a7xMapKqwW9iSdFEYqZ7G36CiwKA/W4TLzBOjzvOz9UV74YC4nlnSJRUcaL/rFuRZ5mzpiQbwHZfVS0StucYv1qVcfp6T4b4WQqA3Bck5B0R5diGAFlkzzRO6HMYLMDxrkSJIWcDsR1v8DEI7w9XwnUouN5STm9bohRG54Zcg9L6Edjw3HHaLv85hNbRDKXLGM4PlZgffo3u9yafOn3l1EhVsRoFOLnsBqp2U/39JoTBrmgYVgPKBcLaoqqAoHaA+d9uUV70ELUUcdbiG/vyOPpUIkpgX6PPp3x2Kva4spbb7EfvxLAQ/6siWuLDT33gwFW1vH3FvXGxHi9Dx0fyUU4Vz/2QfhlvBF0LTxRy287iBPxepJvfgs3fbkxs+pOXkqjP0B5d9NLJe+76aoFVns9uUgD1NgoW/hNI0/NXCLvI9T1pcob48hdoaQoSqITzbhUflj+udkYvhKlxab3Me6KlMbQVlQTQQoHUOCpnDIkYr/yPor6H4Sv5Zu+mL+UUkbD1BTpFXJB1FYEXpjhfMJDOEN4absCIFhTl+hSjOnGU+oA5OYYzLXmW5XvUrwfMz1fRXIJ2DpBG0kKhBjQiBZ9iWXe8ZYww+qbJG5GoQ24snfAQkJcQhKupy3LnENwOJQPKMSNU2B2MwieQNOfpcyWfNeNSY6DltIg+qS1l28/w7tX46cB9snGODYwrBouTHRAJG5JR5q1stfVIMymbgxwg172/h
 6QBzP/JI
 h4rVihMuTzG7/uiFK0nbFfJztPL3bUAQMtl6fIQl6Qs=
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

Changes in v2:
- Reworked __get_smap_entry() to find the VMA containing the
  given address instead of avoiding VMA merging in
  softdirty_supported() (suggested by David Hildenbrand).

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
 tools/testing/selftests/mm/vm_util.c          | 44 +++++++++++--------
 4 files changed, 34 insertions(+), 19 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog

