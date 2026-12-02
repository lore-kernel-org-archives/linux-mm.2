Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D187606A334
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:20:32 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id A61BE6B05ED; Wed,  2 Dec 2026 11:20:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A397C6B05F6; Wed,  2 Dec 2026 11:20:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 975D36B05F9; Wed,  2 Dec 2026 11:20:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 65D396B05ED
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:20:25 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id A9EDAA03CC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:20:23 +0000 (UTC)
X-FDA: 85499555526.13.D0787AD
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf15.hostedemail.com (Postfix) with ESMTP id C1C26A000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:20:21 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lst.de;
	spf=pass (imf15.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796228422;
	b=qFz7Tq6OU0wKb0c2b+T8GoHn/K3MDltJm9USMoKwo0A9IJWBRu6BCPi/HPjrjwzp4X/Lz4
	RCSv16MwTUNrAdO3lIDOZQYRQ7WtTLNXYg2uMZMeJynizPMPolrWBg/Efx7zH32dtqpIte
	9L6zplvN79jtVyhLpE1zs4lZnwTEPOA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796228422;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Gs1LHaitQDcnGy9aIMHVJJW8m+8U4aWVp8lfnKrb7So=;
	b=7CSFQUxxkBetreBNFFMy461gZfwAjsef3HNGkCjwlBu7wP5yfOkwBP+aCTRQX26gjZKlqi
	GfclB9DN4FL9PPDlARTg5pt4oGJGOsZE6gCjOKdt65ac2gvm3rqfygmTxWbu1tI8/oQgmL
	HbUEMqcyF+NS1CwfVMbT+/adzdhQTeY=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lst.de;
	spf=pass (imf15.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id A155E68BFE; Wed,  2 Dec 2026 17:20:14 +0100 (CET)
Date: Wed, 2 Dec 2026 17:20:14 +0100
From: Christoph Hellwig <hch@lst.de>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, willy@infradead.org,
	jack@suse.cz, david@kernel.org, axboe@kernel.dk,
	Christoph Hellwig <hch@lst.de>, hannes@cmpxchg.org,
	jlayton@kernel.org, brauner@kernel.org, tz2294@columbia.edu,
	ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com,
	bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org,
	rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com,
	byungchul@sk.com, gourry@gourry.net, joshua.hahnjy@gmail.com,
	matthew.brost@intel.com, ying.huang@linux.alibaba.com,
	clrkwllms@kernel.org, rostedt@goodmis.org, linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	kas@kernel.org, riel@surriel.com, shakeel.butt@linux.dev,
	kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/filemap: clear PG_dropbehind on lookup under
 the folio lock
Message-ID: <20261202162014.GA4653@lst.de>
References: <20261202142513.2951661-1-usama.arif@linux.dev> <20261202142513.2951661-3-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202142513.2951661-3-usama.arif@linux.dev>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Rspamd-Queue-Id: C1C26A000C
X-Stat-Signature: r6qgiiid6qbxthz91rgdimydmuguneho
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796228421-496473
X-HE-Meta: U2FsdGVkX1/6MWAktlY8CrCijLm/qjUMKFz5Z/bkRhnQ27UDR07OC6i/m8KAIOoVDQNilCY8kzDA6oHyD7ifelv+prOhO6gtHp+B/D8xaq3vzRlkccWi3Uj5N9bzkVs07Qpt9g/zHB2Ff9/KvjiDpSFdeDzKFYFaCCTv9/K6cVtLdjuZ1DIUraQGbjgd/rXjQG8tcsq2rNUOnSgmDRJ+2ti6cfllKznShKUAmo6SDOsu4GHOMdMXDiVORyTqXJkqIz72OHH2szbkOOBH9zpQspayCpaIBkr4e4fKu+xnnX6zAslYVgjDuZv9IG8mxA4xfxJ0Ukc+YFbz22Te5NDoxEM0xNNV7xymQIG8K1u8qJ1CYt7CSDsXFF97rZBYyJC4bPvhhqcbuUsWROV3YWy5Yqn2IjUYA+gjIhdF+CK8w8ViMO0Mfe1dWCnunRf9kC0lsKBwq9XV2eYmQAb8TeFW6rQ1i5ZuDrLa9QeU3h6oM7dWt5N5QsjGDed5wClvro1XICQnZ+i38THIXE1xAwo/3TysnAkokaDcgIxw8yjR5AjYu2DKFLpoYc0R8UyxlqpBBkDOdUhGmDyo2Umd8gJwogplAAUgZdYZv5kA61XsdvPI3YjnNbcK5kZVN4/fow5QugMX25aP1fYb7XzLkoA/ezsijAXBFA/YpoSg/dxL+kPwszCpKVq4nJWLUvmhDYx4nOBSdA/NWyYhl+uuRez7j4ov/JP7DvuJ2Jd7YwVvA33/WwW/Tl+Zdynez6BJt59g0mpSZmUFxWhF7VdlGV4g2RoduWla96ZwfSa4VydxRQuSV/z+Ef4vLimFd+RmK9VtpZ7J7XodSQW3REATg3C3Qlt/PCeqsaMMNJlUxjjEPJrJK36sLyEQy8/ZoON1tZEv8q4aaIgh+J7LuDCAKnUZcJH0RoGo0Tb9ktZKyRjVoO3EKHsSEwygB58aB0+K8Nk7sEHgwDL9ProU5rd8DUN
 6kJML5xr
 EfzGDlCmeRvVsz0xFahgQrThe7Js/oblZKOmPGKMUGRxTEMD2BL28J/fNZ5533WvaSEtVQ2rVh2PqiuCeQW9dMms8RZ8Q9f4SLxFIpAiM8J7V2+wXn+bISDW8zQtjTdCrY2z3nGSVclOFxX1Eonouk2wMVfPIpTeLSPKpD9z+Jwypqu63/rGp7t04Pk3nUDAk+lckKeEA/gZdGgaEI7WWFUf4cUAhNDDcM3QJGgvR9Rtfk+bifDYw4KdOmw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 06:24:37AM -0800, Usama Arif wrote:
> +		if (mapping_can_writeback(mapping)) {
>  			struct inode *inode = mapping->host;
>  			struct bdi_writeback *wb;
>  			struct wb_lock_cookie cookie = {};
> -			long nr = folio_nr_pages(folio);
>  
>  			wb = unlocked_inode_to_wb_begin(inode, &cookie);
> -			wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
> +			if (folio_test_clear_dropbehind(folio) &&
> +			    folio_test_dirty(folio))
> +				wb_stat_mod(wb, WB_DONTCACHE_DIRTY,
> +					    -folio_nr_pages(folio));
>  			unlocked_inode_to_wb_end(inode, &cookie);
> +		} else {

Not urgent, but at some point it would be really nice to split
this logic into a helper as it really distracts from the main logic
in the function.


