Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2E2F1606A69D
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKbNrsqU
Received: by kanga.kvack.org (Postfix)
	id CC5356B062A; Tue,  1 Dec 2026 11:28:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C749B6B062B; Tue,  1 Dec 2026 11:28:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B8BF06B062C; Tue,  1 Dec 2026 11:28:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9C4A16B062A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:28:07 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2C43A80F20
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:28:07 +0000 (UTC)
X-FDA: 85495946214.24.20017F9
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	by imf17.hostedemail.com (Postfix) with ESMTP id 54E484000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:28:05 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kKbNrsqU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.51 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796142485;
	b=gdtCpiM4jwXGIQRQd1SWFAq3wJJVFW1Kl6J6Q86+MLi98Hd4CSDlxUm92gdH1w5kMLm1Pz
	X2QcXn4AGtv4wIsXIbxKDhwW6zs7/dNCyT/VZwpCE9Z3aZpRYQJ8Zb+e6UTtsTn1vWRywB
	MqBp5tTmX8+PbF3A/3TTAQV8gdVVi6I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796142485;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SrdmRQv6JKzbciEp8yXkAQBlIcVegs3FxZm+8KPOvxw=;
	b=v6FabYlYU5keECgPKDKU5x8Jk7zZdURr0KunFyMNmltzbfIeHZE2MJuR9MDquPOnNDIUwk
	LopZT9BmP61JGrlc5/HrE8K9k2uriwZi21KPSRTVDwCzBMEXePo725QmsEa7vPyg50l7va
	fb6jsOYIC39pBRqH/84/aEgRZBG9OS0=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kKbNrsqU;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.219.51 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-91c1f548f87so152204206d6.2
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 08:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142484; x=1796747284; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SrdmRQv6JKzbciEp8yXkAQBlIcVegs3FxZm+8KPOvxw=;
        b=kKbNrsqUz/2mxwmMpwQ5tRj+JKsKoqwl1D37h/fMj2M9BwrEmBi2eVWWeAEkIQcxii
         CggLsRSJMU/g6jHPtFMtxtiGdsh+BPs4m0n/bUDynzVhYCQIF+XI1NIfjq3Y4hgawyP1
         2VkioTcqMvJvjiVJ4yjuySjY7vcTaYD+9artZSSo1v/DsMOI0QGFd+AFZHGnPoHhcVQH
         JaBwL+vg6mdNcpF8PHXprb7vquntmjYK7pz6cIKBCql4AJuY8z3YNY8i9ZEjs+VzDzfT
         YuSNy0yu/Y/jetzI08Bz2jW01HM86z2w+7j5gDo9/xCrqiBbkgjBnehTI8H+qGs78BdQ
         /zDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142484; x=1796747284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SrdmRQv6JKzbciEp8yXkAQBlIcVegs3FxZm+8KPOvxw=;
        b=kJ9uRaH9rZQX14P6vCDS2BuuU3VRPpNhcmRmmPyMBXSC5AHU7op595Jajpcg7t1Q4I
         +pWSg/BEr1xgBGRMQY5jd5+qLKjwaj0+LaYm0QgP6jaiaq5VfppKNz1AprbTtg8EeYYS
         AH8Vg+0an1U2n6YRcpN2hzNje5IH3BAaJdOXOt+DIMt9m3HGS9fEtZHB5SG7ZJLF3Usq
         lTyP8vyc+i7nuWJL1uMhgj13xTevlUIp8F723tqwmDPnqSpPXdfea0YGJ/QxZqatepSP
         rxHMr7kgMJdOZqcG0Bij5wy0GDTii8QS2QHQMYdG/ecOGd5rG9sWY/scqr9OEgMcK33Y
         BcWQ==
X-Forwarded-Encrypted: i=1; AL+hErGbZ3Bi6T2almuHV2jQO+sLp2+ZUjO4ZTp4GwqNnS8HruUiu6soj8PGpeg1OEPyS4LQ3p//CwomOQ==@kvack.org
X-Gm-Message-State: APuU4Z/GZirjGnu46rQ0hXG0v1Juy4rAZhJw/+OuUPNJxb+X4nJYNm8K
	s/QwssbmsI/InHJwYyBok1W4mmFiD00jnhTEw6BcZPPC4iTmKbWPY3Id
X-Gm-Gg: AZFdTZezRAwWOjASRLbPvKKgZ5PVoepfaNdFoEH6kHCrEOK2XMq5bY8jrwT1bqhUfV9
	1Nx4GaIxsQYuNZBzzFwwasAZCEFHVdgLJk4nQe33rrOowWaq2Xv6PivH9C/sWDhEZbx0iy0YIWt
	L64VB87UPa5DfgJZECgrFtmVZQJddkZ3rYyzGktD655Lvaic2KZs20/UnSmLpp5i09QTcR2UdbM
	ZOXRC4S+EzxDqvr4/QupasZVAYxspyDTnXd98OPp4WH28RrYxLWYU44V3Tg7LX7r/w0yqGzvN8w
	L6UBIIzodzCg6I+1ZVAve++2QBIQUMNKrg7G9ZXMRzpNkxj40LMIgQEYP0dkel8T27Z98Qjcjju
	LZE23zGiQpRLUFbh7NI/qyV8dipvQTQhkxnVWzRB6iobPz+dAI54TqEfvZNG2m0dROzCJWeFpAh
	foDWQRpihCUXrzIpz0YS77PKcDSCk7+D5pY6n9eTXL3veOAs7Zib6wl4DISk0X4tg4CKuXjWQYw
	0X3RMKqezdXikbSp3nObRGBYT1J8UGwMZP1KjtKG4gtAtEQiZDB3zzCdSsqA+TFfMUOatEQJKax
	SKAHgYQff/CjApDs11MDL/Ce7eenRnv2zTHaXu3cah1Mm7lGwD4bURKiPo9aZPr8dQLeCZZkHdo
	/MnKZfcgjjDsI1L8NbnIhS6b6xA==
X-Received: by 2002:a05:6214:85c4:20b0:921:1c48:d6b0 with SMTP id 6a1803df08f44-92134b13890mr499989856d6.31.1796142484341;
        Tue, 01 Dec 2026 08:28:04 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134796329sm324019446d6.2.2026.12.01.08.28.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:28:03 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Xu Xin <xu.xin@linux.dev>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Tue,  1 Dec 2026 19:28:01 +0300
Message-ID: <20261201162801.42847-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201162600.42818-1-ndokutovich@gmail.com>
References: <20261201162600.42818-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 9iqq4564wbqiutridiqmdc1m1ayrcrwz
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 54E484000F
X-HE-Tag: 1796142485-634352
X-HE-Meta: U2FsdGVkX19BMKfng8Zs3Dl4tj1KzzhN6DzMXGRaSbhlPIPiEHuxQFyAByXLIJqhPJm7/h+6puo+XPmf380ueCX67mfmcmdm7VvkXUyEw3rq6x7X5zLdMCxDGTyS6qf2zVLLSnPCNmJ46n8b88Ws0TGXvaVekDZkEB191kwtNBi4kVO7A4gdtKxXZ6F9T77Q7r00qoN2S0USrJ7W7pKYn0ffSHkGAKp64n5j6fHxpZr6VRp+ILH1R99/tefGLnumkDcupFATb9q4i/DXuu87OpYBqBIREUJ3anUTGf2DJBmwQAiobEFqU6zWAywHXS9pCw5OSIVms9DQxKE0sPQt2myb1NOFcL65jeng9VBDsklspeKn+CvvAW0MvhSfPbmSnSSSzWA/MXDHPgFksImaTxMOZethiAkjzSEoTbr5QJlivM6G5Y/mA5y3KG5Rzr0nNvZQtKcC/TwlROee+RR3Fc3BHpdzKxyPlBU0xaV62TYogtZS5/GHbiFKm5Crb7Yw+MKMxPXktv7/eS3zSrYs3pDYmGuXODi6siEgwTQMsDGzY4w2j22HuT2RAw1ixn7r+Tdm3/z7iUi+isuA+2CE4OADcxpLHWU4a06dF4dhslmlbfUrSHLwulu5fx1/Fa/Q+9DhyhqrtaSmV/aK0oScesK+TRvP3ZGwdhYUi8UqocmB8JcFu88o6HdJbyjun/WH4n9gxwOQ4416aVpkj+5rEqvkQu6N3v2BNdIEUwMOw0WRwg+05Iiw/bWsGasz5GX86+LhTP0jUiTGMfdNBbchgAE2X35/4gw7WaNxinhE7TuDDb9xze/CBEo/QQIIJxpgbxlRgyfAUDl3Zmhbz4cO1ebaPMrUP62F0BL6Z5vNWjMwq5NmUBtFblALSwE3oxa5NQszuLRFHm/n4FjeB43iQbBPEvm/+LUTAvk++CQZQI6GzTANvvxVSw9T8+RPTx7Hid5v2zTaKvWq8Ilftk6
 jxmuhueB
 neuVvujOiHM81OmK9T1g0lG/XV1fa3srnT8RtYDWj/6rUd8pPFz0qEQlzEZlYrMJGd4+DxW9p5TkDrN5uy/TEjvg4HGTrylkrlN79boX4lbzbaGF+C4/9wXO9U3ytSt6r7Ck+g99jSn3sqzXSMO0Zx3nzx0ocGLxDPF192H6oj4vL2712TuNk1IgIon7UPhR9QGSnaBlsn8G35mKYVP8UakEasHp70oUyipjIcrDtMylWSkGlJwjjGtDH17KHivvpWZb7nq9bMY31Qq2vfEL84nrwx/+1gig8NsXTlXMGvSD/BsP2K7EYwh1Y+nUXNdcwlY8IaaKYAcMCNtR7qHxdOHOhm9W8Hr/CrHxCIgK7RDMpFllQ9SudBJdyRT88dffhgt5ihq987QRt3MFdVlRZeU1o+y70KkMcPWfltB3WRmKiR+R/E+Ptf8JXWJ4QD82l0U2sOpIv+1g7lJYIisibkeAKwv8pXqYC+UIg1UjKHVhrk8BZX7VtGfuq0lTMbWTlbySt1aAkGfX7sYRcdeCAmcZJF8AGwsoGmhZzC9Vu4AX3rEbQ88iR91x1Ey82zGIr1F8W6qMY4TBo2J0UtVA0osliKK0gqjLxGNdOmZeaOEPqcJs8N5klB5xYeNnTucgLSnaG5pVP63HluGcf6P/dt5qr0u70sWPyiozHsDn5fV8jQhaOl3V5NDW6yu5kF4wtlAaXONzYX+zMMLE/EFj7nMXUI6KrtLO9VrgL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

test_prot_none() stores a unique value in every page of a PROT_NONE mapping
through /proc/self/mem, which is a forced write.  With the default
CONFIG_PROC_MEM_FORCE_PTRACE the kernel denies it, so the test reports

    not ok 5 ptrace write failed

instead of skipping.  Check the permission at the start of the test and
skip when it is denied.

Commit a3907a3169d0 ("selftests/mm: specify requirement for
PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
mm/config, which applies once that fragment is merged into the kernel
configuration; this skip additionally keeps an installed binary from
failing on a kernel that was not built that way.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 tools/testing/selftests/mm/ksm_functional_tests.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
index 31c06c72203f..7ae51f3d2c32 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -629,6 +629,11 @@ static void test_prot_none(void)
 
 	ksft_print_msg("[RUN] %s\n", __func__);
 
+	if (!proc_mem_force_write_allowed()) {
+		ksft_test_result_skip("FOLL_FORCE write got EIO (CONFIG_PROC_MEM_ALWAYS_FORCE)\n");
+		return;
+	}
+
 	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
 	if (map == MAP_FAILED)
 		goto unmap;
-- 
2.43.0


