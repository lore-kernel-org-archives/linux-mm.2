Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 852AA606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImkLLroO
Received: by kanga.kvack.org (Postfix)
	id 8A6006B05B4; Mon, 14 Dec 2026 13:24:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8579A6B05B5; Mon, 14 Dec 2026 13:24:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 744856B05B6; Mon, 14 Dec 2026 13:24:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4F6606B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:24:36 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D671AA8DE9
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:24:35 +0000 (UTC)
X-FDA: 85543414110.27.1C9FE09
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	by imf31.hostedemail.com (Postfix) with ESMTP id 08F0A20006
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:24:33 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ImkLLroO;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.201 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797272674;
	b=BPKhX01Mx3W78Ex77IsFty2yYNiWrUtiakAEBNclhcAAjyhnz6zjeGk4E+ou6/sS/d6NaT
	W+XBy7KNY1u+CCiMup/CjOdKxP5U3/1JI7qh8HL8Taa1X5qRqKR69Y/uc5pLXxgFmx+yt9
	rE7kk8EI0tjI1vAKbWgsgXDSw3E+LD4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797272674;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WWJNl8NeD2SukKmU2BwmfNuczpSAdtJyrb8ds2PGZnk=;
	b=4PjLwrF6tnC/IG9m3jRix9MlA8C7HlN01Z5KeO/nUBxIXRNrS6Pyd1PAJNoPcDED1OcbZC
	b2EAiPKvsovPSKTXs1I4PKHJSNVNHfD2WiLTM5HRa1QMN4szgaYHOvzEE+rC8b3uc8AEaT
	acAEISECUzpIduTgsHSD3SrVYP/+Qnw=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ImkLLroO;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.201 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-cdd9779aac8so814235a12.0
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272673; x=1797877473; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WWJNl8NeD2SukKmU2BwmfNuczpSAdtJyrb8ds2PGZnk=;
        b=ImkLLroOQRe5MtTb1hCDBAsadnr8EVWhwVTEzy9cobn92utgCMr1FJSq+K8StUtQNy
         r48ZNlSxEWGtpr1AoidtW2RKN+6vlwsaGTO20RywhiFlxctgYHkwoU6IPkdMNrDNfbc3
         6Ini4AoYNGzDgreJLuy9GPeZS2DdTlqFylZyRsVQYh62RnTyjgPFjTZNQG1eNWsw5Bji
         Q03XgibnIU+aBJi7m79Tyz+yvpEXyZuKvLVaABowH8joESfDJAOAvP38/2+nUl0GRUzl
         CUdAhQEHNxHc6lKsY2JzNvVxWVKCd3Fv8zULavT5gp9SAj4BvkfIbY6niMcV2430iAlX
         s5XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272673; x=1797877473;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WWJNl8NeD2SukKmU2BwmfNuczpSAdtJyrb8ds2PGZnk=;
        b=S3fhNDboVFPbRm1R2zAp/abHs8fgTJb8lOVWzka2/DXEmTzy9dzOjjGjUsN9n3hGn9
         N3veIOF8nMFr1I+1S2A9pz6Mn9KTQhwRU4T1OscStzCR1EmtKdRU/BBkdG6q3Wv7Bxo8
         Sxf48pipGHnbd6npNtdg/OkevQZZRNkU9CwW7f4TwwbUYvt5BdZZch5pZnIj/a21Po3d
         qNKY7BffmYnptXEG56foM50o0MErbn5VZP6TMmgu4zuzkv9WDNmIO4XKaQIxWYNCTe2h
         EKxkMdAflPxAu44zY74JY7kjnCpNaU1uNT3bgW0g/W3aIfebjG0g5Fxnn852SvOr0MSD
         X7wg==
X-Forwarded-Encrypted: i=1; AL+hErFhdFJPpXdG2CJJODrh9UpkaQts6/43VplNEYiJuW6TanM+rlDs4DO7cK9EjOHGjtCL6Flawb7eDQ==@kvack.org
X-Gm-Message-State: APuU4Z/VhrYc+45QATVz8PqMi0MNsiaIc12vJziw/qpfe6wJ8I/j6+Y7
	h4ra03TR6yV+miqOSlvJkTOpjKvx3LXKhjabEDg+FsNc/tZTPPice8ly
X-Gm-Gg: AZFdTZdDsBE8GUWxpjwX5kq8bqYrmOpChjbCHECJ5eWVh8ATsv2Le4y6PBA3LDsYLbE
	cO5+bRSOblHVqus3d5g8ymBkd+wqEDNfgMZCaQ0uHbe9xnlyLW28/sbg+tRdDD6psvlOvncH9eS
	dqsVG50gLUsxttPeBQiRwiIwKhNFBPeiN8/UFioW3dNEKbhbbvI8xy5KSJD/muqIvFX7Y9jZS9a
	xxvb6dxywxN8bmv6ljDiJbP48jKiIBoHVHNyyd/QBCwSdMmruVSaaPzBznddAt/LghyP2nUm5/D
	AHD7CF9r1AsEZ0ElVBrtxoJUhmrGwpcVnZXIkvuh3iairyEivo/bVoit1ClwdpWmjrIssBjJGk5
	VjH5GXg3wjs4QVXdI5qt8x/GrgJ1DD41+8UXOT/WW+l0OBy1CvnTF0Fb0Qrru+FUEIxIrmM8VLy
	yU+SGd3phl79KVBMwnn0aynTGQhYYmG5L43cbYiaBINfhLKZqublSw9vfcC92m+E2uWzqEtsjdM
	pCVv6roGmF4aGQOgCxF3iCGMpysUPxOvs4pX3Ve5GR7GMhJIp1U5JudFXE3UmetGr/2mHjEDF87
	nLHRSd0Vn8Uy+pcHVB7gxrlIeh8eHAqlVlSHIbIs5dwyqY7ElZClkw1x352RncV/bAuINNwPhEg
	T1C0OkgllqxI9z46wdc/0bsmht8mp6ammzS7UhUrCEs9SowWI2EkxL9hKOAmb+7X+3VGq7PlSUB
	N9aoa/vAQ=
X-Received: by 2002:a05:6a20:10ca:b0:424:366f:d02a with SMTP id adf61e73a8af0-424367f1894mr4950218637.41.1797272672662;
        Mon, 14 Dec 2026 10:24:32 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.24.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:24:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/2] selftests/damon/wss_estimation: handle early
 access_memory exit
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:05 +1100
Message-Id: <179727156586.53.4795069381314079945.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>, stable@vger.kernel.org
In-Reply-To: <20261210021206.112209-2-lienze@kylinos.cn>
References: <20261210021206.112209-1-lienze@kylinos.cn>
 <20261210021206.112209-2-lienze@kylinos.cn>
X-Mailer: b4 0.16.0
X-Stat-Signature: 47pq3hoouknuxyemsgssen7hugfd87rd
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 08F0A20006
X-HE-Tag: 1797272673-124861
X-HE-Meta: U2FsdGVkX1/fLx2+w4jG35LISuR43DwZagSQoDN+g49cjPaEivJ/AAVL2EiBU4f9BLeJha9aDtCXS7/HcGqlL6Krk3oTfD98fnOdEaMTn3ezAhRpQT+kdfB2m5hOiZ3b6grPaHD2gEzX/5I0s0r9Wi6dIFXS2BcJK/5bzEdiq4Qkh0dcCJdyeFFeI/licu5wxMAvmOrOsZck6b9EJOMh0ZsCyhEnScb7MhNUfxZalM4dBSBG0Yhr3f840Ny2/fqrWk27cfWh5WWc423BX5wsq40SjeITb/b2MfuSuDxtCD7zSomYoIN162cxIfbEcwVvVQdDw9WxxFhGY8PBBOi09hAhEi0eJnDpYx5FKx6KOtlR0F+eNrWFp51V0BgtDTkDmS/w038bJX0E6AETbrd7zEJzwCbehEqoBKWNTdDWenml4aHl49otM8Op/H9M889vUCoXwx3F6RBkV+9zMME9o6gOxgK2CddU5qjGhWLo2l5GfEzicTsaNkyKyLdmcrka/IvoT7HxX8b7Tk+lLK05tjXjEm4EX5nRl9iin6GGHU9GWM1e53d8CCYjtwQTtBHtOBEUmcxzcV6AUn0xSxrVRaxRWyzadUXciCyqztL/tJ84CPBqVT4gDp1LfyXl/Gm3FAFSXjXdcf9x//8SguWjr76j8mf4yzz6AHtfKCuCRCXeBdWzviWDmn6XJzRsFytVkM+4Oj4tmog18nn2Q/xFJUO6wse5S140U95zb9jmLUDoMNyKWm2eha+p9iOuYsI30v6N0QJcyztSsWKoOkU4+ODRlj+/yrMQT/MsRFuwE8VO/RyVQ0B2Z2YPPgDC58k+Wy20qVVjr3wcNcqfVN+7BhVHfSKNG3r0X+VWxbKigyR4Boiv4SvGU2zi70/jkS+iBzEYaYb1pfSumcAgA1KNe/TBJvvnpim9Wp3tlMh/U7nwTryqsguOTb/g0qbG0v1pzmHKqcmfBjKYcZViUMa
 wLqUTCCY
 MBf6W5lEdR640e+K37J2zk08Bjq6FfJ9GzvKK6NKxIGFDl1ITl1fwLDvS8c8kG1QIQM9PXrUrvn5keegt7cxRwlBvdCiP3kdUlX1oSvP9RADuIcBVQ/D7gR8KFjje9BXoPojCEhLvJqN7nFnl6ZStZJZLd8YH2QVZKo3ew1CVNQtnSfJhbfot3JjDqDnMS5dGj8Z9yfqfIoguLMgNjXoHA6z9otGiVWOObMEsyQ0bdWJEtY94FV6WYRTa/Y1hwHllfJPkx7sj/9xra/cOTdjpo1/u8b+R1/llZGS5empfIHB1xwgKGR7tGhsKK17asQkORZHtjnahf/jvSNAIQEhT5RbyucRtO0y/tl2gGXiME3uRDG1tgQDVfa+bAPdNHPiJGWfI3ZRytX2i4hvX/Tm0Zi3SRpQrhp8suURt9PqpyceyPYB3uk73RtHZjM9/bAMEaa+sbViaZJH1UvVSSsXFjYcz4F4G173n8fJ2+61OMLljLi135hT30c0JcGdRvcY4C1q5ZUJXcbtja8pl+KDXmS6B0V/83r9pys4SGgS47kXhfe9h4Q8SjVWalFXIhfLpNXptzb5VFMK2d8Rpn7lckr4egONvUpGENcRsiAQBOhVp5LsmBtIZ7bcbRerytMmv270MsZgNsubwVR9RvD3BBWnTREmtS0FdlclzQ/9YPP+ig332UdwIiYFfVqwUgicg+6zI2bmDnCRjAk0JwHIpWhXr2bZVv/Her8dbl+58GvSu/pI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Enze,

On Thu, 10 Dec 2026 10:12:05 +0800 Enze Li wrote:

> Skip instead of fail when fewer than 40 snapshots were collected, since
> an early exit of access_memory in repeat mode is most likely an
> environment issue such as an OOM kill, not a DAMON failure.

Makes sense to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

