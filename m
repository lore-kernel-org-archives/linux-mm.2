Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D8B33606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 01:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nB8Mnzi2
Received: by kanga.kvack.org (Postfix)
	id AFA5E6B00EF; Mon,  7 Dec 2026 20:25:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A83EB6B05B0; Mon,  7 Dec 2026 20:25:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 94C286B05B1; Mon,  7 Dec 2026 20:25:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6BDB06B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:25:20 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id CB17E160B2A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:25:19 +0000 (UTC)
X-FDA: 85519072758.22.80FB952
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 2CB5DC0017
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 01:25:18 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nB8Mnzi2;
	spf=pass (imf10.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796693118;
	b=odNCgALDE2nx5v75bJoM++UjMefzYx8GMmnbt6Y+htUWG5u6sSNoCHza69RuPVGv/PpBQo
	tyOfmGWAFcfp9+MvpDyxnPG6o5xS25ZPv8DgdlwaDd7REIcBAnhF0KSgzaMX3MywQWNzAN
	3hns5js93gvKM+5UUNt4ZudgM54p4xo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796693118;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YSe++SvPbtXwyeAzYOTL2uf1PTivazJ/TFQaBWjp7Ww=;
	b=OtS/KweEbn4ldsm/nh0SEV4dM/lwLe5bru6/O1oM6qcNPzC2KxZa60w4A02ZQIcVVLjT4x
	Mns7gKJA8UJ6Mu4m09eU9RvJs51Ltxbsr9dbc7jqXAonr01AM+GOY4CriAiKlg5l4n4hcd
	k04fvRhp1FF6myLOK7zoadvRSKQNsWc=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nB8Mnzi2;
	spf=pass (imf10.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5D04F43E7F;
	Tue,  8 Dec 2026 01:25:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E41111F0092B;
	Tue,  8 Dec 2026 01:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693117;
	bh=YSe++SvPbtXwyeAzYOTL2uf1PTivazJ/TFQaBWjp7Ww=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nB8Mnzi2Rd/u7rVIjPi/6StFld+1CCXmy59ugn2iqbj58fkQoCwqXbKlECs4aQoCV
	 nFfQhmWA08lPLNiv7v3VqWsEhjvmquwj/vrno6LpjEsVpNgBprmIgFtmxmI7OzpF4M
	 6xSx4WId4I5nEIhuqjnNNXCvorbuIUW7GTXEv/I9IG76CGQRRD5r407U9CER30JJBH
	 FcHj+Cj/Qf++Ys/7vMoDN888tojDG+4iFU4RKoA42b3fZ7TmRqh1+N36SlhrrVaLSI
	 dP4o+qOiDO/zOsXBDeo1cmFURhYCNVroEiG3rVFcTTn5LdaKqDX/0LG2p76AnPTvlv
	 zB7jLRzxyClSg==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Aveline Noir <jm5905938@gmail.com>,
	Honggyu Kim <honggyu.kim@sk.com>,
	Hyeongtak Ji <hyeongtak.ji@sk.com>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 0/4] mm/damon/paddr: prevent address wrap in action walks
Date: Mon,  7 Dec 2026 17:25:03 -0800
Message-ID: <20261208012504.93594-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207102306.cec65d5af9e4540cc0bef39a@linux-foundation.org>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2CB5DC0017
X-Rspam-User:
X-Stat-Signature: wgd67eze8fs85fkfk1y5iahfbjynuiw9
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796693118-370266
X-HE-Meta: U2FsdGVkX19ou0PRNcjLnYMEmGxme+vo2BNeY72yMrQhXvt+2lEkTjbDX5gkycLGPN3SjXck8Zcs9bi42nxDqT3onDJKqnW7bQs4F+XZ70lbOVIPwBl/DcBLPwTd6rO04T0/uzQLzDIXMm2toSYAr80RjdAl3Z5ZVbxuPLboQxeY5DZvahc2Ao0o7Gq0FfObxjqe//hg6URHI55LZ6mOff7Oh6q3nSIiiCLigzCw0I9Wy351eIksTkKCGZmA9lEvUw6RDpIVfb5fGFsoSF6jLpbFBu8GEA953QOPg5D9Jei8FWkmMBLbkSzjE0vVckSCV9BhFz9TA15X48E39EOov+NJ3RHvQoE70v/4BDXqVUMdDhHFXFESd46GpLcbofGCZi5jNCrHD4I3h/jQ4afYMLESX/WY0dBiRLY53LappPnDOcAXxxEs/dTaMJW9AUkV7ZJ1oVKKoKMZ8I2BpznXl1+JnKjfDp5Cgbn3PBVQMB+hWK/U2ibmzBP6ESJpnA9izqjiahuiE/iWDlS40aSHCX1NWPat8tJFJocMyGI+J/WOspMCqulbR9HHziaDm19o9LnQnz89SN9032zrfrjj9ki6mU8o3RTz3QeOMOUDgm3WFi/37i6m7GomngRVCN2lWcHzbobKS12++uReu52cSd78P51/Rbdu7Hiyn03r7YUWK5McEQ7b3Q6eR2RE3h7VEyCSPAlS9WaKi7TRriLKeKe0MBTSNMDcdRVAV/b7psccipVHO8rUJZsbzvW4uF/tHyXPijmubVkvbOm06kNgsZ/nSnChBJFlPves9LYeYnccJ3YYiF20qeMWEEi7Zty/VIjD4f2tUxl/lTXf7EXMrUn/p5b8Gfbr2OrtmESPRbwgX0o9IcWBggWSEUjWE8hQ6BhDwMdiQJR0lqfOuJPXkNgChT1zJY7jnS0OBURL5yOhkoAwgKl+P8HZbTW+z440RCFKHuZavKofN8yBFPR
 5kVDLNua
 QHmCkbns2GbaO6LQ8EwrYtg/kI+yJ4ktBB8ShgvXDwGoxHqkAt9gco2mfyo7yjBn3nsG7zh8rfF/hDXeb9wO2DAoAyjUhjUAQDFQZvXJUjBvmW6pRSbGfiUUy8VoH2IKrp7QdOYuub3G8BuW1Vbe3+zpAjdsstoLGbF2ZC549ApnBLx9gHySejAED0f6iv3TROT/b21mqA6SnDzQkuM4d7nYhonTz/rFN5tzZ1B5oY4aDofNXMfJ+QG/y/Ut6VBP7+kq8fBtP255qh2kB2vpLURKX3BbD1laCKI/1zSQSGsmL8W8KeWXR2jzrdOF2ESmaYkIGY3JS2NAQzGPnhNJJIfdzyQvN1bt2YI6EiYxfRzkOP+IIBi1/84wot3qSDqdtuXCKC02VTwtQQA+vF4pbGSqWI2C6FtgItUrYkwKAwM9ap4lhtWaMNCiaxAe64nrAVoTdOq90x3V5XE2HUkOxnxiHqZbCaWcXx9bOJp8kacWBtlDWj7ok/Pnd3HUDezzfOZbhTEC2UlaD7xo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 7 Dec 2026 10:23:06 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> On Mon,  7 Dec 2026 07:20:23 -0800 SJ Park <sj@kernel.org> wrote:
> 
> > Hello Andrew,
> > 
> > 
> > Please ignore this.  I will repost tomorrow.
> > 
> > This is for a hotfix, so I based this on mm-hotfixes-unstable.  For the reason,
> > this will cause merge conflict with a patch in mm-new.  I was thinking we could
> > fix it after this series is merged into the mainline, by rebasing mm-new and
> > mm-stable.  But, depending on the timeline, we might need to send mm-stable PR
> > without such a rebase.  So, I think this series is better to be a part of
> > mm-stable PR.  I will rebase this to mm-new and post tomorrow.  Sorry for the
> > noise.
> > 
> > Please let me know if you have any different opinion.
> 
> that's an easy one ;)
> 
> "mm/damon/paddr: skip non-LRU folios as a whole in pageout"
> 
> threw this:
> 
> --- mm/damon/paddr.c~mm-damon-paddr-skip-non-lru-folios-as-a-whole-in-pageout
> +++ mm/damon/paddr.c
> @@ -268,7 +268,9 @@ static unsigned long damon_pa_pageout(st
>  
>  	addr = damon_pa_phys_addr(r->ar.start, addr_unit);
>  	while (addr < damon_pa_phys_addr(r->ar.end, addr_unit)) {
> -		folio = damon_get_folio(PHYS_PFN(addr));
> +		folio = damon_get_monitor_folio(PHYS_PFN(addr));
> +		if (folio && !folio_test_lru(folio))
> +			goto put_folio;
>  		if (damon_pa_invalid_damos_folio(folio, s)) {
>  			addr += PAGE_SIZE;
>  			continue;
> 
> for which I did this:
> 
> 	while (addr < end) {
> 		folio = damon_get_monitor_folio(PHYS_PFN(addr));
> 		if (folio && !folio_test_lru(folio))
> 			goto put_folio;
> 		if (damon_pa_invalid_damos_folio(folio, s)) {
> 			size = PAGE_SIZE;
> 			addr = size < end - addr ? addr + size : end;
> 			continue;
> 		}

Looks very correct to me.  Thank you for doing this, Andrew!


Thanks,
SJ

