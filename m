Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C6FB606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 15:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqKPuGUk
Received: by kanga.kvack.org (Postfix)
	id 12F9E6B05B6; Mon, 14 Dec 2026 10:51:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1065C6B05B7; Mon, 14 Dec 2026 10:51:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 043CA6B05B8; Mon, 14 Dec 2026 10:51:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 93A6C6B05B6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:51:09 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1B18DA024A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:51:09 +0000 (UTC)
X-FDA: 85543027458.21.79900BF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 7EB7A1C000E
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:51:07 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LqKPuGUk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797263467;
	b=yAvzh94CU313yIJzM9wac1NF+/wLcXh74gYMUu1ydxOu1/dvaSCBwMxlQFmhatyp9dKRO0
	NNJJm/8eicl0XkMz+cLJ0aFVrucqpSrW22DtD5BWSFB3VmjWQ9bi7GVDpf0IaSMMajiQ8G
	j0eaiQqpkwSlQK7DwwGt4mA53Lo5+Qs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797263467;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VR3c3s7uFW3zy1xBd8oNxy0VbJqJMkIBXUKpgrvxNKY=;
	b=O6XgY+2X7+A+mCgJL7IPuDAs+18pU1ITcxQwD/7LUP2CBNPe3Uw0Mt3MYKxSnrwPeO9hLG
	xzbnFZieL9MIWVNkumITSW+r2TkpH7+MOoQ/ZS7/5MRxZyoMBLoOZL9ArqctzKOyL7ZG6B
	battV1uuJ3pKCFUm+TiILMfq3FiE2oY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=LqKPuGUk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BE89B6226E;
	Mon, 14 Dec 2026 15:51:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7B31F00936;
	Mon, 14 Dec 2026 15:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263466;
	bh=VR3c3s7uFW3zy1xBd8oNxy0VbJqJMkIBXUKpgrvxNKY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LqKPuGUkabSKOXZY8WR/fFQVaOFuoIOodpAmQXtqDJTPFIsTt2ae2Fe49J5Pg2t7x
	 7V+9zqUvf30EAZlwX05+UY4mJHZjmG7zHBeNjlYg4LiaqASB5PUPfaPtitfuC4Uebm
	 lwwDyqsRCNbkDXMB9R2FzWaaA0/KwYE5cNO0wmYdYg6S5JI8F0PkMtj3pxG+tIkCCw
	 VXuYaNu9YeDpegiHPNrWdhimIOaYnKlRzKoW7PVpQxDFzGmGYQxaHHiUkmV4sOs9qr
	 23Q4jD/iRWCbL7VEcyH7FqXBU7S2U2UyRlvKOoeV+V4Z9o0iyk1AWHSf6IAx4ShrPd
	 aAF/5iZ4tkWfQ==
Date: Mon, 14 Dec 2026 17:51:02 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Gyokhan Kochmarla <gyokhan@amazon.de>
Cc: stable@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org
Subject: Re: [PATCH 6.18.y 0/2] mm/execmem: keep the ROX cache huge-page only
Message-ID: <ayAQZp8EDf1S1dne@kernel.org>
References: <20261120174919.3789837-1-gyokhan@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261120174919.3789837-1-gyokhan@amazon.de>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: xana89so9trijc74fkqq71hrx8zzoooq
X-Rspamd-Queue-Id: 7EB7A1C000E
X-HE-Tag: 1797263467-64796
X-HE-Meta: U2FsdGVkX19uFe5Dmpa9ic5MpV1aA16JalUf9MJaH1aRWUBjZUQ4l3sp70jT8UcwZOK8SMgEWJWTQxAmsOWpG3Sjyh43QEvvJX/FxmsQGQg+qq4+b6FSONblOtNkk04oN5/vh/v3BNUmrbzkDWOo+BYuYAUMdLvlzB9OFhmvi90WRWEy7Z5yEG6pGNnccyBNc/btosQR7KfDXF4VIeH2RzxlyhU+HNzGe858rU2fHUr3aUtJc5e1V43SB1DnmKvdGWMBgGRb4wvFcF9B2eiyR1h6L8q/TdxZCahV/xUNq71Y5g9uGDkGUMoVd63Ma5pGT2m6U5p4kNOOxTiw+JuXXFBVIQlqtyKGGr0S5RiWFLAqFU1Oa0KkCWpn+zsFpPp9a75auiX95X6Jyp4u1ws3NOLSsa0sTfK8WEEy2shx9lvi3tq9g4aER74Rny+Fm6HNUjo6czT4PqRv75ZtRkp+mqVzkziRYU62rub7wWdFRku6FPVWpnsj/wLfCccwsRdZuEw75GMKDUXSEthddgxv9ik8NHwrYZv0IMuQ1IZxZGahSF1KOQ7DcuXVxqUkvhxAVlQCdXgCdhRvQWwwZos3JeptbzRm5RddWJqzFe63a/KAk9isk1NQjrt5eCcLMB0QwqEWVHuY8VuBdmmN0VlxPC4kZYgnQY4H6QnAw7A8o5o8zBzDT8p5amkeo4a3BY2yeityHwjVNQamkhQtwImIadQA33xAaATv2XvQTGQj8URDi/QpOC4MqJLcx/Q54gjUK5JwdEo8LRvJoMTmc/Kh0cW5+iuQWsKIGFACT8wTrCTf4nlbxiLWzFCzeQywjDp2vLYCAggg7zEGwPm7JlDUU6x4Odo22xVQXQ3nRmcbdk1iIrHCAXxhIJ2g9aVt6NA4BhXCa0XmVBz2gzv6YEHOVsetxyjU8bz988SCErrLyDAVdaoZrFbBxxfBvBgZWm1lTBaLdKuCcfYYpw9YDV2
 2o4jolGl
 KGuiaM03K9VIEmCxuhb8vdpu3ZiOerJl0cmxg75U3OroC/k70DUdFwXaw6GQwVccmlqvoq9QBoYsNfkH8ULNe/rxJkIqKpEMJ2Zjh2hMHFNwgX0V9Y0HCN4yyEd3mnF9dir313DkWEm8qIqLwZxNjjeVVGSmruF/+Zdwb1r6gudmWoV95hbGV+QD3ft0oNSETdsALo7lcABJNx/py3boDK3mcb4FiLQH9oqXq3pNyd0lF+1QRvDT0RKdbi/293S/uzLzM7lQVrtHiPjun7JH5bP+kUxhHjcuEbtOXF1iCHnmQN0Ko3g7u02XkupQfjDedlXYj8uyfCO1uTbjk6rQty/LHFFQxNQaQqWDM7qiBB68OmDyTQeIKiBzSELUr0ICoS8kN+95lLm2urSQN5k4Iv8xLZSk2CWikWN1Y0BqOVp9QlLtMY5nFrn6UdeNtJkH5qX5sfOSUP1DXLK+c/Mhah7CSHfWT6hCkUQyy/LHmgc22KEjlcTttkQvxhg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 05:49:17PM +0000, Gyokhan Kochmarla wrote:
> Hi,
> 
> Please consider these two mainline commits for 6.18.y:
> 
>   d80773cedde2 ("mm/execmem: handle potential allocation errors in the maple tree")
>   569db54d8b7a ("mm/execmem: make sure ROX cache always contains multiples of PMD_SIZE")
> 
> 
> Gyokhan
> 
> Mike Rapoport (Microsoft) (2):
>   mm/execmem: handle potential allocation errors in the maple tree
>   mm/execmem: make sure ROX cache always contains multiples of PMD_SIZE

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

>  include/linux/vmalloc.h |   1 +
>  mm/execmem.c            | 109 +++++++++++++++++++++++++---------------
>  mm/vmalloc.c            |  15 +++++-
>  3 files changed, 84 insertions(+), 41 deletions(-)
> 
> 
> base-commit: fd7cfd39c88596fec816639ad83cbf3e9d316372
> -- 
> 2.50.1
> 

-- 
Sincerely yours,
Mike.

