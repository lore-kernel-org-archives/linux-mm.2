Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6D86606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 14:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PtSw2TDC
Received: by kanga.kvack.org (Postfix)
	id AA5A26B05B2; Sat, 28 Nov 2026 09:27:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A56B56B05B3; Sat, 28 Nov 2026 09:27:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 96C556B05B4; Sat, 28 Nov 2026 09:27:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7A8BE6B05B2
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 09:27:13 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id DE809A82DB
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:27:12 +0000 (UTC)
X-FDA: 85484755104.18.2BC49C0
Received: from mta0.migadu.com (out-62.mta0.migadu.com [91.218.175.62])
	by imf25.hostedemail.com (Postfix) with ESMTP id A1E8FA000C
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:27:10 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=PtSw2TDC;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf25.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.62 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795876031;
	b=7gVF70XUqGEFEoUjPQA2uxGQTYJ6JlZokkFPGGr3C/r6VI7bpwptLHUGMwMHqJ5r7o6Eg0
	ASzswBikxFXZOB/w6vsirZ02CslYo8c4/CghtMPCq+0hXmOGfqnNyZpYjD/fI/Uvx9bTnI
	KI2ik8LVVW0SJx4K5ayllP5MxoXH+kA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795876031;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6YxoHD8EjvwNzsR5djM/Ziwv7IE/NIkQh5YxPmJQqnM=;
	b=PgAD6vlYNaJDOy/TSm2644CLWUaxUY6ZfAxVS6+WKklpgfgyfwz0F1W2DcvrfQhCWIR0+2
	5UsipYXpCaHuW2+tPJXVJJObloO6iqsPW+CRnTCnQEmqsEjpPFbXScrReqwCCbcahavV8r
	g6D7xOEjgtAKG0I8FtfUUpXZ7uXEh7w=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=PtSw2TDC;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf25.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.62 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=4iVLmZMWa4TmUPMVJYNzqUOoeGWgk4BWGeE5J2RaRK0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795876029; v=1; x=1796480829;
 b=PtSw2TDC7PjphsML8CmyNK5FbC7DXbBMvSzykBPvD5Fq9THosx1DGN2/EH0Gb3GMp1EoQeHs
 HdHtK3eR0WZTmKYDKcTwCE8jF6H6NJQeyQ5GiCJxesIvjIub3JIMp30HtgXCzxE1X5Lr1T8FoM7
 os2rZijOpwMzF7/r6wzjDojc=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 7e42a4fff7619fbe;
	Sat, 28 Nov 2026 14:27:09 +0000
X-Mizu-Trace-ID: 7e42a4fff7619fbe
X-Migadu-Flow: FLOW_OUT
Message-ID: <8b85137b-d3c5-46f1-b232-a4df47f086c1@linux.dev>
Date: Sat, 28 Nov 2026 22:27:00 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 16/27] mm/damon/sysfs: support REPORT_MADE type probe
 filter setup
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>, Lian Wang <lianux.mm@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-17-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-17-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: A1E8FA000C
X-Stat-Signature: e794fizcf3ykdwnjoycangpjosb1iqjx
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795876030-265419
X-HE-Meta: U2FsdGVkX19Cua7AFO3xzt+N6txzWoQL/7KVy60te2USEQCQktM8ma6CgJ/KuHCDRRl3DMO1LAnlqdts5spWnU+Pc3Nfe+TN33fjfXuL+SkwibwT4XWCaYscBGWmDhM4ZyOf1Wk+HovnzYZVPigl0AJCg9DbCndcLfBHw0+B2kqRe/BOO6xcyMjRD5Fw0hfhFJn2Y4tYvxf+uETkwx8h6k8dNQ8HgCP7tDeWGCzldVCbQsEOKl3r0fbnYZGz6uGHhYOL9hS2PsoR+JmutvZDerTqunFfiiHaR2aLdPbiGomQ6C6hnp/0XGn9ZkMnUeWHLIT6EdRn+a7nOs0Be09hvd9SOIlPO/TL3llMVQLlP9velFhyUhURAS3vogOAGV5PLMezV9d+3akuKNK4yldjpZMRd2d6NWdW0uO4YppWyrBspTKeYJ3CCD45sjFdlXfYucysZb95NS8nGEkC1v+EaDrFX/n6Qnuf/A/YVC4h651SRJv5ZplEF6/qkYBTceAlTzgGLnbCxuzhXch5XP6oktqVe6qBMOkZnofbCawXS62iplI05IqVbKdFk2IBweXwlAiJlZYUmPamdnqIBMbvHvm7RgFURPMMme33DoV+yAusPO9FRw/dfuRvnBKq+OheEDJKC0et0DBrYTmyNzogIZ6e9VORN0RjhmSjEVz4V3iFKL/ySvT7Z0tVaF3UHowrufi6PgS/odsHO+dsNLtLj2wdJAxeX+iVpCXnNNcmRrToPsDF5hw9564rv9GZ5YrCf61HGO+RtSOgB6FLWaYikwCVgPxY5uUZB9nwrX40fLDx+byEPFjmK3qK/6C+jeKrPTL4XQCKmvGJO6QQifEH2dixDGMKvCH/V/1X/hscGY3zRPpCiRs+IQN9CsjuohOv5SMi8acsBiahVUsqkAEqqaNwguyAnZQXJkn1WAnqMfAtB/yPxKyW59t69tcBYmvBzXanl09j0NpXKZhzdg7
 9xJcizyC
 +W+SvuHP8VfsxkAYDwc30kjM8Geb3cZZHAZow4BwJc0PV44Z6EfLNxgxB2e+j13JVqUDEN6yFBWDNeEGPJ1omSUOdl8gCi/i8oQ7iMJejK3O2lUzaZ9ohJtjD6ELsA0fSYv3FqnBeP8WP08wGNkgM6Z+FgZofpOWuHIvhryMq3SBKUWt38IvkRPovRd3TiqQ5iBXBMB3Nn7HeYeTYyXRX9eOsKwToS278iCfqGYDNPzc0LfiHYO1amjT2a1s6MuKxQtAJro1ln4RiqeVSHOIYlkM9HmVW5mq0cfsfHZaUUOvuDUFjndPCtJ5+MaoL30OLLFU/VX7Nko1a2zDYQzl4hZ152jlUhwi5oFpwo/C1/pSrU1uJPr5HW8cflicS6PQDMu23xDSuvIlhyqKQ5ZE0bpOmG7ND8cUCs047Z/P6mhjDAb44SQPNK/QkrM5RY8pNAQGDa14zAILKDUSykn2oBKc0nzjLMDQPMwRW8joKT5HyTab1HvZzv5lVzOELM+xzni96upy3Hq1El+v2TfS7462qvdBARHnRJaPi6yj/eub6iHhfjxhqK9QXNQaPS+RuC9aTdi62FvLiSGk/mxdrkwMkOBjZy3Wzeuos0qP+PsmhrTTlwqzsEfo4zvJRQNDgSvRXjnhK314FeyZF4G7MNvgLmA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/24 23:36, SJ Park wrote:
> Accept user keyword "report_made" to probe filter type file.  Set the
> damon_filter->type as REPORT_MADE for the input.  Setup
> damon_filter->report_type with the filter_report_type user input.
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

