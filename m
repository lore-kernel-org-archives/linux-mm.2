Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B26E606A324
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 01:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lLyoYweI
Received: by kanga.kvack.org (Postfix)
	id 2F4776B05B3; Sat, 28 Nov 2026 20:16:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2A5026B05B4; Sat, 28 Nov 2026 20:16:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 193BE6B05B5; Sat, 28 Nov 2026 20:16:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id F1F8B6B05B3
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 20:16:58 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8BDD7A07AB
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 01:16:58 +0000 (UTC)
X-FDA: 85486392516.04.BE3FC1A
Received: from mta0.migadu.com (out-61.mta0.migadu.com [91.218.175.61])
	by imf30.hostedemail.com (Postfix) with ESMTP id EBF5B80002
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 01:16:54 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=lLyoYweI;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf30.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.61 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795915016;
	b=t5flzPB6/X30/Xf9hywPLe529O1MPy0xLYzmbsa8rbpdNmn8AK+mv2FwS5dVntUGyoNYCP
	SU6BYPQJLS8MCQtcSPrpa4Jx/lD+Jd2CR5pdipdLMX2s/Zd3AFQGZ+AayuUCYnwI5VtdMw
	O5oG3WOszSTW/WtexqGBU26FkbhGnD8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795915016;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VG5GrFXUlrVZR6mc+6DNCUQNeY4E97sZBx1ggVMH00k=;
	b=8E8pMcWSYx6HYCG8GED2R4JCfZVKDRAyJ4KR68bIhG4Sy4H0Kjdwd64tsZoY0S64WCMYq9
	y5lkTA9yLcRdj5lqZJH4SSG0y3+scaezrzg8aYNBFoRnnYSxdVhlCkfliMOye/0ijcEyzu
	YC+eVpBAGrtUK3CTiltDQHCFlYIX+Mg=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=lLyoYweI;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf30.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.61 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=cfKYzT4pciPIRheJ0TMNsDauphdS1583A02zfV/AGcA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795915013; v=1; x=1796519813;
 b=lLyoYweIkmEovZW/hJ6DJUp0UQh9xMRT9la41d1y80uBvul7TEhXd6x4HpwZ46uA8K8qvZrd
 ihFrKZEgT9GU0o2FJdDQ+oelSCn4WQb53JGQsXAVMjv0ksYmFosGyNGxKaXtCADGNLJ0ZUJ/7Kb
 ILTGNZse+Eb1yJP/n+wWfGJQ=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 16d1140ea530c317;
	Sun, 29 Nov 2026 01:16:53 +0000
X-Mizu-Trace-ID: 16d1140ea530c317
X-Migadu-Flow: FLOW_OUT
Message-ID: <14084089-ace3-4c4c-85f1-60f02a721284@linux.dev>
Date: Sun, 29 Nov 2026 09:16:46 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v2 4/4] mm/damon/sysfs: remove damon_sysfs_cmd_strs
 and NR_DAMON_SYSFS_CMDS
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev,
 linux-mm@kvack.org, Lian Wang <lianux.mm@gmail.com>
References: <20261128222959.585723-1-sj@kernel.org>
 <20261128222959.585723-5-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261128222959.585723-5-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 91cgqrgfaf38rk35b37popyjymig34zc
X-Rspamd-Queue-Id: EBF5B80002
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795915014-563233
X-HE-Meta: U2FsdGVkX1+bzFgMWAOi4tJx+tE+dZl99Ji7poKXNVvesVlWCGxp5vqG+FYzQAznR17wFUTKYaLinP1nfLrQr4hWruMG/dhSAPctfs9rx7FTej/DjUzjROGImNFzRtXB01TggJDGNWhDDBmecW8G8Ik9cklPuBW7KWZUsvs32bEFF6ud5Khiyr18aNn6nQyaTHUNP/YW2L+fCjjHrU7dnTNu21bhkyg9hqRqSgzu24xPg8UPNjcZZoCLyHnxmtCe2uArzRtP1bHBBorKSy0ji50Ri7AtKWnUujUD+HI1DSNUauoR2vaMQNJMe0vxXo3Jnz4MC2N1SKJ3vShjfBDVOnJmCocMBGJUaY4xNZ6lAd4BMrOijQAM27pKgTCq+ZTJ7creahMEsyMGPKIKjagoBxqChnDhBp06O47v42pK+lm5kx77gh3W4LYDm0SPoMpH4lbuOwMW5zE/d0kpld5SpB9t/LEaGentr88hCCa37h17E1JoGTamcB9e74bLbhmuNk1ASafRNK4+dF6OwR5fC8tigw9xmHR3A7gNfU/0tMUPFz2GXXTD21fkogbZsHCwNRebIjibRafq0Ny8JeXlfg5dyjVEB80yIyaQrqdKIyJHSNHQeDssuZRxH1KAfFnyc/4udTd91BBJtyHcj5WveYB+8ueOBCjSW/wucf9J5rsN2AcWwlP/HXuNT0ElMbBGEUn63z3WY9fXpj1ivyMlc7kevCxM8XOclw9pMfk0HmQ76C830k2gx8VO/XrRrYoGOHnsTLOA3QnmEGlRnBHYRBp8uJiAo1mjmrgXjsdXBTbxM8BxbzCbPGwp/7Ap0Lkx5+3SsQ9Le5ucgbGy+QriZ5cSQ+UM6fODnLX+OOdFtIXXlQqV9UAhv+6mSEIEzENaAvBtScJQalM7XzYujkaJmIMWTkQN8TgeH0DaeefkA/OljQOFuw+OV9MK0SvjKU1E02rfqKKidtSe4+oIJv5
 0sOZYwJ/
 g3cdJh8UD2nazl7MTrzOvjW/IxYWSkH0duJPHEXkLTL8qWAe+3/uKwO/ML1+2N+wbACiKACKW9mSz51GcEubyjVb2+V8Ywj3hHf6dXM2lM2CrTP1XFbWl8SiSWoPLitF4GRB0vFqVtAaI6US4BRcfRHL5zvWs/v7IYX8WQ7txWtNt3BBoiY9lptS88RHTdHZ3n0OQ5iGtczTj18YwD73WqiSSJR9aKI8hUqo8YOaIHHTHLodDgk2zKu9a7LnXhcttbZtURwRpFAlvju0kGGDRMsMozS9lgzaxZdcgwuvdRGV5gZuFhXajQJTYea8N8T+cWqSIDfIUQXj58eFPBZj+UCktRiUXIGci7PN1vjTn7tR46PkVGsfE9NCSjjUT02hdTNtvBsakrxDbDOlEE0gp20VvsMEnM1zZKgcdyrCOrWHvu04Beq8TLDZ8B+CwAosd46V4DUJLs05qrU/2xxbs8poSR/bbSqqVwMhzb71+cTsoZ9X+WQYAQnfdAvJ+C8hacBFEBmRbwedLJtVCrzgHlWVDBagjWJ2b2YvbNHa9rBEU55ld1X9Wz/0xmR3msOYd+AkdvkAgKIssOANOOrjUpw/Ke6JenzInp940uApis9v+iXA+/OOq7UqPnnzHhfbMywdAgtr7p7pwxgd8zvfQgEtymagXpE71r2wL/j1H7Rv+WNxD1q2kLUHezJkRrsZCgsO3g0xI8OvEOS7GPlE1IWR8uprBpuoqaDMFxmcQF3AEkz7covdr6wdFGQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/29 06:29, SJ Park wrote:
> Remove damon_sysfs_cmd_strs and NR_DAMON_SYSFS_CMDS, which are not being
> used.
> 
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze


