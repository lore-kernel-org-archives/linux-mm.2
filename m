Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34F77606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 15:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaVtg+Jz
Received: by kanga.kvack.org (Postfix)
	id 537366B05B1; Mon, 14 Dec 2026 10:25:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4EEA96B05B9; Mon, 14 Dec 2026 10:25:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3FE506B05BA; Mon, 14 Dec 2026 10:25:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1AF166B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:25:32 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B174E1A0C02
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:25:31 +0000 (UTC)
X-FDA: 85542962862.28.00730D9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 169D8C0015
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:25:29 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aaVtg+Jz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797261930;
	b=rBRktUsmrNsI9ZzegZ8ybHGgu8PoXF41a224GOVIzGlZg+MLmazAMU8AkjlQZFJMOzbjWO
	C+szUaQ2KP+m88mfElEXDcCalDqjgqlTKd5q4jVCNiHwaT7amcNOOE/luBR3DxGg9wp+R6
	bikw+M43vWY+zt7LIUjhm2HoQbzZh+w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797261930;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PM7A3b6LcsgWhq3XeCy5cxPpCvFkiTj40Ah6nBF0y+Q=;
	b=s7C0oSwycUyvEdcDbrhfOdVzGbuEuMnpIQcqUdJ0mFxGShMrLQLhuxzt6VD5Pi26Txe4i5
	rfZ8t9xV8Gze2otIGH2gBOdV+p3DaqDaBb2lNlUhewo8TCsVDYav9XkJWK6xXi8mKeTjy4
	YQtLqvdangQuT03yBRUSODfccXjyZ1A=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aaVtg+Jz;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 433A0438B4;
	Mon, 14 Dec 2026 15:25:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4C951F00936;
	Mon, 14 Dec 2026 15:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261929;
	bh=PM7A3b6LcsgWhq3XeCy5cxPpCvFkiTj40Ah6nBF0y+Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aaVtg+Jzsz9xGnCI8dF5n6qHJ0YNICtYBsmcjsPHRoU/eMUX4IVzmhOfScnzjqt4W
	 bqXthP6czyPwbpqKzequcIWUc4kOOd9fcTxjNIH9Z5UgoL+JC5VPYKJ2SIGDLAyou4
	 d5nG6x21Phsk0FuWHAcTdbK9j5uvG2vXwEeqTh/aSgwOx88AInUObY+xugGhEH36Cf
	 pWp3JTOVYfSYOTAbeFTgZYkT7W36KEiqFcgar7NLelfg1bZl8yTJ+NyPvONMBqiDw2
	 +qmMuovJK0IeJVRpzXX5oWnPWR9d49i3jsfrJDyHZbkBJ0U173jipTfsN/gEmaLyiW
	 PnA1aCs2EGSpA==
From: SJ Park <sj@kernel.org>
To: Enze Li <lienze@kylinos.cn>
Cc: SJ Park <sj@kernel.org>,
	shuah@kernel.org,
	akpm@linux-foundation.org,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v2 0/2] selftests/damon: add support for 32-bit systems
Date: Mon, 14 Dec 2026 07:25:21 -0800
Message-ID: <20261214152522.97165-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214081531.501398-1-lienze@kylinos.cn>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: muruq78jz3dyf6ghzmrz643ipou4cxac
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 169D8C0015
X-HE-Tag: 1797261929-961852
X-HE-Meta: U2FsdGVkX1/udgjCCEP+4m1xYi8iYn2UDLvHfbIj0eHXbuv07bQ95X0wfvGU+CsuXWDbFFgiLzEdIjRiS6P0wolF/5jufTqwJuNAP+SUzS2UNIV+jiC1/hReS3M+anWkQM29OBgAgSo9Ddth7BvwG4REWwTWqagIUUMsPPvGc7zGqa5yeAerG188h6LOEDyF5Ajr02PiNjeEFJODRCzJ/btq+kSNc4J5tPfQkaviYVkbLxhqeANyalm6D2GVyRXlILMenQwSaPAsNoXRxQaKXILsP7OV0/K0aDyST4izpry8818p5PDpAlAQwOxIk3MY3oI058wcbdmwgGcDsM0GKL5OziZZntCwlBYooAwzo0oiMDCyc4p15fM1TwSSVRU87R+GkICoDfVMkAwpca/TTYPH+mFY4IpChA+CQ180SZd+3TlSGSVTsfpXj1gNBOPOY2gjvbxCBTqZFSR+lo1TkVaqW+Qp35mD0O7ld1Mn3lZTsq1IwvyqsYybS/eZhtQpXEVdgmXxA69w5x9ZerZV4jsJrBpQNswzOww/Hq8dXSdrYOEVGPcYPGgiC6UNz1iKOqmypn0/V3Nwb35LilJ2tPZJPospbP6/vcMaeRrxc4knZmZ3rrd6La1xAnMYrEgb4E/9LjcJUlxF+e8ezjns4dsE/l0nqOrMBL25M3eZOTtG0Crp3RuaDvbW68b58BGB+416I1DNPQOq2DvsVRiyKOfOcuMGwTV3+j99sc6V2G6RwR1cH8KiqkxZxe/T7/wmx7yOE4GNIQstUaY4ez232xN0UzwdtEVLOKE7mbBxnyEn+Ksc3MYSORuEpFblhTKQVwYFC/pEPsARB6Qig1soVD31DimkAp91r5/w19e7YYl2/GRp8XD+E3kY3c7ACitajsjJ24Z/ctadC2JgKcwRHoGDmytDU+ExVz9BWHi3+8PJvewcIlnVJw6zCey+cwC2N060PknbkvymxY/dS4B
 oQBmuB8a
 j+uzEO/Dt9G/TfpWI78xrrGM1DLQ5oT/gVzwp53Q++CBmnlbWx/Y9PlI2Xjt5lXIfKswjyZWeJmGmg4a2COyRgzCFJ8mUzJxZQEL0p4N8LoGuVDG5ZcaPQjK8PkoSL1RTSzRVbXH99JyKxGa3C/ffxzjduzAIWkg/3EqJU/L5H9S8dmCJdBRdIrk9PG5FTyh1XEPRnmkYjdAHHIGt6piJbCWOqA3ibMmVVYGsprTywCv+oIYBAdtaCWH9TtWKghnYCzhyVvsp5scHlxnB9VEdjWx+xt+hiYgVm3B14YnM9GceqK2STOh8LJGXwqhDLZtRAL4qoVYoLjtarKyvUPOPJcNefxYD9IO5PpkYTK2sMsFUeErdSP535nkdRnjiYRkbC6S1ti1DuRMxWvwlJ1lw6eE/LPKOI2G+JoMXrMf96IjRiNOTeiBZOlQgVyrNO4GVfLI1qOvcvS6N6nvVd+gjMUdJU1n03djc/A1MIvxEjRBY5k3HT7ISnQmmzEZRKsV82Pb5
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 16:15:29 +0800 Enze Li <lienze@kylinos.cn> wrote:

> Hi,
> 
> The 32-bit overflow fix series [1] needs to be validated on a 32-bit
> system.  While reviewing that series and preparing the DAMON selftests
> for that run, I found the tests fail to start at all on 32-bit systems:
> the size and age maximums are written to sysfs as 2**64 - 1, which
> kstrtoul() rejects with -ERANGE.  kdamonds fails to start and the tests
> exit.
> 
> Make the selftests work on 32-bit systems.  Patch 1 sets the default size
> maximum to ULONG_MAX in _damon_sysfs.py; patch 2 reuses it for the age
> maximum in three callers.
> 
> Tested on both 32-bit and 64-bit systems, and all selftests passed.
> 
> Thanks,
> Enze
> 
> Changes in v2 [2]:
> - Use ULONG_MAX, obtained via ctypes.c_ulong(-1).value, instead of deriving
>   the value from the native pointer width, as suggested by SJ.
> - Add Fixes tags to both patches, as SJ suggested.

As I also commented on v2, please share the revision plan first and wait for
additional comments before posting a new version, from the next time.

> 
> [1] https://lore.kernel.org/all/20261211030914.2026084-1-liujinlong176@163.com/
> [2] https://lore.kernel.org/all/20261212083126.596414-1-lienze@kylinos.cn/
> 
> Enze Li (2):
>   selftests/damon/_damon_sysfs: support 32-bit systems for size range
>   selftests/damon: support 32-bit systems for access pattern age

All look good to me.  For the series,

Reviewed-by: SJ Park <sj@kernel.org>

I will add this series to damon.git for-next tree [1] after 7.5-rc1 release.  I
might make minor commit messagee updates if it looks needed.  So, no action
from your side is needed for now.

[1] https://origin.kernel.org/doc/html/next/mm/damon/maintainer-profile.html#key-cycle-dates


Thanks,
SJ

[...]

