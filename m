Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C8AD606A332
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 10:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JtdmG7e/
Received: by kanga.kvack.org (Postfix)
	id C18D36B05BF; Fri,  4 Dec 2026 05:53:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BEFDE6B05C0; Fri,  4 Dec 2026 05:53:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B05FF6B05C1; Fri,  4 Dec 2026 05:53:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9755C6B05BF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 05:53:41 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 241FE12030F
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:53:41 +0000 (UTC)
X-FDA: 85505989842.08.14640C7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 7FF3A20007
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:53:39 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JtdmG7e/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796381619;
	b=taGi4G7LODOGIIrT8FLOoH1tu9NreOF4XLPG7cAqCZ89CHTrFwAY1r4AlZNNLGejGxmCJM
	AmM0jCnX8kXcqW+Zu14CUjrpG6OiKSNz2INj7j0HCUql4Ay5Yb4xYLd2RX/dCmSU22av5a
	670FMWCouvUP1dVRT1DCEstd6ipqAzo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796381619;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jgYjmlA8qYw/bT3MzEmvbJG3qQvsYs2u1Xxeab3Pz80=;
	b=U2LeI3mx2LahhZLpRS4DvGcaax5Z7IxXhf3Tx58YWBMaX7oTZSd+sdwRg3hUKrMqxYss63
	wtOJbSzQp+GOsowCejiONSWypR+AHQnxiSRxLQhdqbvS/3atHnY7b9HC7zwpoUQd7FYrgI
	QefWXC7k1eg14ewMg3V4vrd9ZU1mhCk=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="JtdmG7e/";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B13D242D69;
	Fri,  4 Dec 2026 10:53:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BFD51F00931;
	Fri,  4 Dec 2026 10:53:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796381618;
	bh=jgYjmlA8qYw/bT3MzEmvbJG3qQvsYs2u1Xxeab3Pz80=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=JtdmG7e/0azuQilMoGlZdgh7oiHUQlu/bqg6IUX6zFciIKSq4kvdrxpNS3sDYMkXg
	 ilkZE/aWNxz3ec6K9yfSEieixocEIfPoWdgJJLhZG3m0sv0qY/frGBc4Pc/CSlVXUa
	 jv8bM3iAU9fFx4RphvOUXx/0XOxar3oyISq7CwM4yO+YTG5BhzmF/w131uMNaLnRmI
	 NEMbf6tbIl93HLstc3qw7vmuTGzT7r8NBHQwGyue621c5LEXRZAv7LmdN6ghCLT6h0
	 9oxX97MINdsQShtQHKVwD/KUfKobvJg9J4OuEkGdPwWLgS9vv+MyQ32mlpNFZc5KkP
	 2xlLwmx83dT/g==
From: David Hildenbrand <david@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, hughd@google.com, 
 david@kernel.org, baolin.wang@linux.alibaba.com, hannes@cmpxchg.org, 
 yosry@kernel.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
 chrisl@kernel.org, kasong@tencent.com, baohua@kernel.org, 
 shikemeng@huaweicloud.com, baoquan.he@linux.dev, youngjun.park@lge.com, 
 alex@ghiti.fr, linux-mm@kvack.org, riel@surriel.com, shakeel.butt@linux.dev, 
 kernel-team@meta.com, rkeilty@meta.com, atish.patra@linux.dev, 
 dgreid@meta.com, Usama Arif <usama.arif@linux.dev>
In-Reply-To: <20261203180253.2129141-1-usama.arif@linux.dev>
References: <20261203180253.2129141-1-usama.arif@linux.dev>
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
Message-Id: <179638161133.3748.10876680271097703992.b4-ty@b4>
Date: Fri, 04 Dec 2026 11:53:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 4kpg9aadszifpa64kzncugixmb6cegjr
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7FF3A20007
X-HE-Tag: 1796381619-448052
X-HE-Meta: U2FsdGVkX1//sA6nQ/VrF6HJqxoAUxkWT7YIFc/EGM+2z0Z9yU06Vjhkr1Z1XOyJyK2ZiSiHFDa5cm6I/kfqnC5FCKjLCMHsc+02SKC8wI2UtC96nkk6e/9Zu5i4HDB88IdLvj5l6wa6XsGUtzeD637J1NO7szrMYoA4PHMH3O9Wmh4K8sZSjKkpQf0y2dwRj6W70pb1pLd+6x7foZA/W7JBoqm9I5z2kFY+jubw6G23IV6xEle99fvRmKm6ndyAHsBp7fdLTzBWRPwZ3D/v9DVzE4j+6iIBkvu66I2FjbXKNhgQH0z/vA7HiWBDWBfj2QY3sugOs+GEdLLIEWL6RCTiEMrs/ZNnFHkYHViUbKPSD5NxV8GV++UL2oupYg/OcbOnQmL9dyx21+WKvOCVUEryQImVM3gOndWsczlEPp89jt9mjeCLe/kBgU9y2Nqoy8ys1fVOXJNEvS2LKWv0m2nuTNpLMcoIqdpBTKcugy6Xumhz99noo7Zm48Yey5sv7wV2UMm1HvT8RcIiwmezl5xlimBnlJ39kCH+ZxQGizCT8ACzWTJeElHN0/Hg2J4LddhLgZwlFCjNCrC2DiUovF0hrP858D5N06o0QYiEn9i5ukS07qTsnXq70bHC7xrJuZIBTMq2M4Xk3rb04R8lQdYAo7cDFc4h//Bijlp17TLlmY+oBbYUe6oDgGYB4760ilp3SQG7A3P9SuUuI2jAKVkf+5VicjHm7Y7//6xkwyrwUtM9D7eDy1WsJnT7B8Od1uk7YSg2OXcsiJbClR6AFcOFqbv61kzttBshUEMlMJlF1AYoIk7BuAAk+t+KneSHf7G6nuUtdAknJr/zpC3GtLTIB2RttjyWO0GB0/jOHq7yWLx1tBVq9+Lu57bZW3CNDlv6/sp3FyLRqGtN2BnRyVorpddiwnAEXOPWeDQVsOmLyYyUGQBG/e+vJMgpEhCpT3ejtmqRZlOZECI+hOq
 H1HTK/27
 VQKXfgZeIWew5lIczv1CrLibiNmi44zep5yyndki9st1/7RcRs2rzPR1pOfzbSHDcdDiYdEermD7KxO6z5bzIxkW2v2cbW2snadsmwmrLnYTzkuM3WGTyuOcPp90SC/fmGqvw8Z2MHRV09eu/2lcU6yGRz6e1Eo9birefXfrmwP1X+77bOUv8WlmwkR0phTeTQrezcJ2cXsG49mQ8EmqgKU0bQ4e30WQMIqk5aW/zC4QXBHYgSz1r82/en5mHvBz4WwvCX4PVqs+kzIM9OTX8KslSfrnvmNsuV9wFycAEO8Z9sjJaWTzKsWLnC28TJSml+3DsgLbbIQUzjvu4VAnqheQNgE6LWri1Ogrx/YxjQfgaHHXCD8qwXCrH8Z5/oGyzEMY4ChAEGaMyC0ertQtV7CApT08PHRPdHlqcQBPbTbSCAPsBd261jq1w3Jq057uSv4pV+lar6BkeCZw1AhtIKKgSEQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 10:02:53 -0800, Usama Arif wrote:
> Commit 7ed825f0f766 ("mm: bypass swap readahead for zswap") made
> do_swap_page() skip readahead for zswap entries, but
> shmem_swapin_folio() still only skips it for SWP_SYNCHRONOUS_IO
> devices.
> 
> zswap decompresses in the faulting task, so readahead has no I/O to
> overlap and only slows the fault down. And since zswap loads are
> exclusive, pages read ahead but never used stay uncompressed in memory
> until reclaim compresses them again.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: shmem-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/shmem: bypass swap readahead for zswap
      https://git.kernel.org/mm/core/c/49038a28

-- 
Cheers,

David


