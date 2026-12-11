Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 73C16606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 06:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kfEa+12S
Received: by kanga.kvack.org (Postfix)
	id 7EC216B05CE; Fri, 11 Dec 2026 01:48:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7C3746B05CF; Fri, 11 Dec 2026 01:48:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6DA636B05D0; Fri, 11 Dec 2026 01:48:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 493916B05CE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:48:03 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C566E1C4361
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:48:02 +0000 (UTC)
X-FDA: 85530772404.11.10DBC36
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	by imf20.hostedemail.com (Postfix) with ESMTP id 1AD7A1C0003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:48:00 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kfEa+12S;
	spf=pass (imf20.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.215.176 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796971681;
	b=xgeeTNqanra7mFVzEx5LEQPlOL6dFEQMUF85fspmK1JSDfwY44hG13sncSz1pRMBxdtC9K
	8g0pp8l/OpdIEjAYf9fL3qLHpyfRB45C7pXP0L40ssFdeSshOvo6UM2XPlEdBGW9k0GQ31
	TpCqbXIbTOvjibKvI6UgZ/c+2nRbKzo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796971681;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=NewlQpmH7etVfNNcL9jKsArmni+EBHxJsLkCtMjkT8E=;
	b=Yuv20Imkxtox2Uhptrs6VTAdfJ9np4lz2Me5xdns8flaojb1kLxyMaERrP3ExlzxFacmAp
	U2Q0ebS+boMrR/JhN6EU0bEzfbRb4BbJvcSy53E1v682aWDvq+u23jO5XJ0aan0d7pCcAR
	uV07dMCZH/mQmaKfnoDyscWplUI73W0=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=kfEa+12S;
	spf=pass (imf20.hostedemail.com: domain of vernon2gm@gmail.com designates 209.85.215.176 as permitted sender) smtp.mailfrom=vernon2gm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso112679a12.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 22:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796971680; x=1797576480; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NewlQpmH7etVfNNcL9jKsArmni+EBHxJsLkCtMjkT8E=;
        b=kfEa+12S9jqFTEJGaZgSfk2DFvWF+9vLyre+MmxeeI2S/xFoMuVlJZsTJ4Sy0saFX1
         zZhl0OlLz8UlzlppMftmYaHpuISNkaawmzkSTj72JYFlulJ8zyESejoHOE2cakmlCqj3
         uWbu+T1WoNffP+eMYaAp7anVXbmOYdCa+qqE8YvTy2mtek5XqKZibBfLkHiNc1uhgssi
         GjqoH+YMyIUgZjxV/sm9z0lWmb+MKyKbV/tWwoXzjMfSe2Y+hXu510JN04ojb0N9KvBg
         zBHM6YDOzQ3HRjbSvtCMKlHgsgqjWMRfAKxUnryGVsI14wgUAi2UWw7l+zb2tu8SspHl
         E47Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971680; x=1797576480;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NewlQpmH7etVfNNcL9jKsArmni+EBHxJsLkCtMjkT8E=;
        b=wm5XmAkypMGOTZydlDtKJwQXegVVH252S6QO6qqrZnK+f0f+4wvnmTXf1l2fmcoI6Y
         Id7PGEWPbNxJQnvbk1RESAMpfCqxDCEQaYyTNhrA81/gXDEkVYG6imevLbYaWuRZGi8+
         y48/mQcb+LWIClx/Caha8F5d1ZHSmRxru5RfUKuPK6/DfIuwRv0pI2qa1XQBxt1Rel5J
         xn30xJ5cob2jnVdFwrGMfy1fIKe9lyVJJFmXhBTW5Gsns+TzFFrEJrZTPImSVS5Dnv7g
         pAP3IW2HWnrN4pGL2s9DniMwfHV++qH89cwUMVMN/1j4rC0HFj2Se1y6jSDf2gT7pPq4
         Ovfg==
X-Gm-Message-State: AB4q+uHjMi1Uzu2qGeMRx1JOwCReaMPhQF5w74gHW7k5coGQ3FYCvwV3
	Qir9rzppuPqxMCL9l+JYPbmQsfoCVfj4tPm4AxtdqTSIMRNLezueQCBRXBgJSA==
X-Gm-Gg: AZFdTZdsh8k6tKGkhcTEqLAvg5r8TA9TOAvU7AXZ96MH/XvC6SxqqqKYwux6vO8Ffej
	dgDhX4CKQ5e/uQOFJCwRPrWO3D3RpGoAYowBHNbzFaXq0DwHjt1kVtBsCkBuC8gotwzdKGUi6+u
	D312Ry2I5qHxEmAOFgCi+2xb/6IY+s4O+Bmk+gTX9/Ex6d5LryL2IefolfvsKa507wgjzTmHQxd
	Xmy0I/UcTZgzYQ9SiJy0UZgVYGpDw9QzOGuLssveM35hRe8lZmD3QPqukjB0rmKqFJ5BXRP3eje
	8zGXHX86DcApYOVY0kXAwtB4OMD3ECzQ2iFHlUUOftPQQ/0qpQeQIF1Ee603YYQuq8oZbO+drav
	VulsxAOYfTvdogCyFWWjjF8mQrdtnPRGoXE7RFJnYj1AQ46AIkUU2jsB7GpdFpP+Dukdfm5yWa8
	9yKn1q4hHV3q0TmRkCv/dSWEJIE1t/2uCq07wEZegIBMytC9BADZDH7EeL0QWUZTvlQnls8FiWn
	wdHVuxAwyjFybbEuMg7Mvwn7rcfA0tbk3HnZIYbFu74N8GVov1EWXe85DEeV9w85hh/imi5H1dD
	dghAR4OWULJpLU85HOt4VcOqoEBdkpPvdmJKJQ2lQwnv
X-Received: by 2002:a17:90b:1c02:b0:3b4:c0a:9b01 with SMTP id 98e67ed59e1d1-3b8ba80574amr1119369a91.35.1796971679774;
        Thu, 10 Dec 2026 22:47:59 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8c6ce177esm942095a91.13.2026.12.10.22.47.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:47:59 -0800 (PST)
From: Vernon Yang <vernon2gm@gmail.com>
To: david@kernel.org,
	akpm@linux-foundation.org,
	muchun.song@linux.dev,
	osalvador@suse.de,
	manfred@colorfullife.com,
	dave@stgolabs.net,
	nao.horiguchi@gmail.com,
	hannes@cmpxchg.org
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Vernon Yang <yanglincheng@kylinos.cn>
Subject: [PATCH v3] ipc/shm: fix SHM_HUGETLB size overflow in newseg()
Date: Fri, 11 Dec 2026 14:47:48 +0800
Message-ID: <20261211064748.759170-1-vernon2gm@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 1AD7A1C0003
X-Rspamd-Server: rspam03
X-Stat-Signature: bxhj7ho3d1yk9w633wwh3ajwq4hana3b
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796971680-744677
X-HE-Meta: U2FsdGVkX185MqPuim9Row+skIK7uLRwabh7Y90Jc+kLb0RfuKMTUOqGxfT/yR1awkFBniNIhqZRdmZPrp2lZP57FzTArcbCD8pBo2aG4BJ274s70PrEz45E97cZIDYeacjKcoiGF3X816sVzz1+ICZ9O5g3+jdvTK1Q+mMZ3hbYT7k1uGjzrO5UQ4sEOetAhEmcLc2ouPRCCO+bIfzGgOJQXDqk7HzY4QJqdnof8bmKctHjzwvoXqIpy3g5qOTpxKm8ml1v9YbhyRCr6E4ei3RRk6SNezLx0hwWAhcaE/XJCnBgy/iCWJxx/VhyoEfEmzFxrfg06qzVcEmAQVkgpVOTgBR2jd1WtE7kT9SPfcGQfRc3MI2RCfIKI2WENT4dcOFgs6FFlc0BJ2CLggZt2KmYwqtYNXFF9+T7S4R9Nd14Kb0cLmopO8auOH6hma+EU8z2bPO21xSfyT827SbhLrl+58bPRPjit5wayzkegX3YMN7ac8WTfK8BA5ms2dQXA+ZPGzoDVXH9bU0oFyJWlwaSeGgVEXPi5sKhNvWaSs+5+8ykV41IHgFnalbVn/IAgyiSYl3n2V5VkkTc2u5Z3QWkwWcG1urxF08vaayNNwECebeItRdy7NJRw2XxGL/G1rt6eI+JpwuQTeowsEhUfYVreCZjtnoFgQLKqPtWzGCcoLK7PhDO5NUJclunkRzbglSdqTYe6wLlGeHNWfbmSSSB9urH2ukEkiLWMaUeyCp5UhCesYnKp0ccP+axc4QM7BDVdiqh2ea208Xrlw6qe7nh0bNZIGMPNupE/a6A+hndmrBjCHuXdNulZm6aHdFZ3CfAvdbuCO3LeL9ORLBG0KmR9Tfzzibcp4MDj10sx/VTQOzYODULc+WIXzwBLH29AfW4Fltxf0eB6knNvxLGoiRgIn7njf4hIIzWTPRmsK2pbgZ2NJ4GV+UIydhiGJXyJWvrPdOFq69cNrvaL18
 jAB34j7T
 63nVECv23bcNTLvHbWeaccRg4qtc2X/EQE5JjMamoshfSobiRLMVF0UEDwQSzxt05BqYlDnTPt0eXbk42F3hTaT8kMka4A1Iyqu/PeHC1iWsLBFurf8NoSHyLHwBEBmHZcWYEoVrM2cugKlv+VpVipBM+lGE7H+nVEJXCNStrFG+Lbnsk/IRSHR6uypc5QLMIXMzI4fLvv66Go3Jxj5aCcKBl3z+YtCnqO23Vcg1KalhOe/ZKCbBxhooViJ7Jpwibv9A5j0nISHFlfyvuJjTA3YcASbhvWkSpYfTO6ajKFAT+OttA9/jC64SFBgG2a/AoC/fDJgfkjmUKshysSZPs3t3UU0bQ8xXeEa28owHQY0IM2jauTz3JtXNU49EkBYkGNv5Wj6+Dqaekhd09YVIvGLusVkcWUph+JHkXWxvfLL3UZ7adaXRO9yYsNtwScH2KarbHveUyXGmsI1NR4XLswLlyn/hjlYp3ERxOT1LJgr3//l+a2zI0L8tr/qofv0Rrb0a5nWWpzyDzkOXEav6M4wm8dbwCSU1phPj6Ek/N5p5RNNjDJa/IfTmPeF3yA+qMlqISsmIEi2VtU2CEUJnSIlTwM/D//Swl6DuI2ls6Mtv4gKRZwo7mCDRbu2B0xJP/NHF1EekkWwGQbPR1bzVHaG3QHX2f9932QaZiC9V8PX/XpHeqPjAid1n3cP627nKJS/xJHuGVwixbDpS9QOwqmMry42GatHi5k1c9W7yOj2HV7BrknNlds48zhyoCcCKgCH7ROOuqp0iUIEES+LK+xzu4O7cvgoKQC2EM4HBOUhXkYN5qU6/mhDgnog==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Vernon Yang <yanglincheng@kylinos.cn>

Two missing size overflow checks on the SHM_HUGETLB path in newseg()
allow shmget() to create invalid shared memory segments:

1. hugesize = ALIGN(size, huge_page_size(hs)) can wrap to 0 when
   huge_page_size(hs) > 16 MiB (e.g. 1 GiB) and size is near SHMMAX.
   This creates an unattachable segment backed by a 0-byte inode with
   no reserved hugepages while charging ns->shm_tot.

2. hugesize is passed to hugetlb_file_setup() and assigned to signed
   loff_t inode->i_size without checking MAX_LFS_FILESIZE. With
   SHM_NORESERVE and hugesize > LLONG_MAX, hugetlb_reserve_pages()
   succeeds and leaves an inode with a negative i_size.

So check for ALIGN() wraparound and (u64)hugesize > MAX_LFS_FILESIZE in
newseg(), returning -EINVAL for both.

Fixes: af73e4d9506d ("hugetlbfs: fix mmap failure in unaligned size request")
Closes: https://sashiko.dev/#/bug/linux-839d5886-6759-40eb-860b-64bf7599f112
Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>
---
Changes in v3:
- Remove Cc: stable@vger.kernel.org
- Add comment for first check
- https://lore.kernel.org/linux-mm/20261210150743.613959-1-vernon2gm@gmail.com/
Changes in v2:
- Move the MAX_LFS_FILESIZE check from hugetlb_file_setup() into newseg()
  so oversized MAP_ANONYMOUS | MAP_HUGETLB mmap() calls preserve their
  existing error codes (e.g., -ENOMEM instead of -EINVAL on 64-bit).
- Cast hugesize to u64 before comparing against MAX_LFS_FILESIZE to avoid
  a -Wtautological-constant-out-of-range-compare warning on 32-bit W=1
  builds.
- https://lore.kernel.org/all/20261208130536.291507-1-vernon2gm@gmail.com/

 ipc/shm.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/ipc/shm.c b/ipc/shm.c
index 83ac223352ba..f7c2f4982561 100644
--- a/ipc/shm.c
+++ b/ipc/shm.c
@@ -748,6 +748,11 @@ static int newseg(struct ipc_namespace *ns, struct ipc_params *params)
 			goto no_file;
 		}
 		hugesize = ALIGN(size, huge_page_size(hs));
+		/* First check catches ALIGN() wraparound to 0 */
+		if (hugesize < size || (u64)hugesize > MAX_LFS_FILESIZE) {
+			error = -EINVAL;
+			goto no_file;
+		}

 		/* hugetlb_file_setup applies strict accounting */
 		if (has_no_reserve)
--
2.56.0


