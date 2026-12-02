Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1BA84606A32A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCWLUsAj
Received: by kanga.kvack.org (Postfix)
	id 36BE66B05CA; Wed,  2 Dec 2026 08:49:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 31C646B05CB; Wed,  2 Dec 2026 08:49:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2332E6B0629; Wed,  2 Dec 2026 08:49:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 0AB466B05CA
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:49:11 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9D2AD140322
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:49:10 +0000 (UTC)
X-FDA: 85499174460.19.526EF41
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 0782314000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:49:08 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aCWLUsAj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796219349;
	b=LQuhwqaQY1ljflF+Wz7+fHpQp+AILygQcnTL2sxH5mYx/lDoPlkT5RYa906HTrB5zgirF3
	BGnPjlHW0xJFNeYsHBCN6YRVKtsWgUbHsEL1M/Pq1atCzJU8CG6p0wHLxof6rds77FaLjW
	zB7Zt8qqIGNVLbI6jo0MkrvZro65IIo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796219349;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1GrNmIvpJRI8Qmb59H5IxQRkDCdjIEzDbs0H7eBBt3I=;
	b=ahVE0wmb8qTVv45iTsbqAMmpYCt4CkbSR4cPX+JjYL7PFLixbIoSJ2tDkuO3kFrQcqK9oh
	qXT81rut6Yvrn2VEza1mtOhxtI3SjyZol9Ld3QhTCw0jXnS23T1xdTOg6yQWYZcP2sXvBX
	0W99294Mjf8nKq8mKwf3Cl//5+PIz3k=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aCWLUsAj;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashal@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashal@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 666074067E;
	Wed,  2 Dec 2026 13:49:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 906361F00896;
	Wed,  2 Dec 2026 13:49:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219347;
	bh=1GrNmIvpJRI8Qmb59H5IxQRkDCdjIEzDbs0H7eBBt3I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aCWLUsAjcgH+L4AMFV7d6Y7FLQLDpZo0FOX8pZKXjA7tMhApXwur9JBxBdzS4QeJM
	 VOuwdW1ehAc9uJlcZ8kcvSMzR33C1BCGmta3cm4nEBvC3gpDllJH8fln0/ShpRd2Cb
	 SwK65hxjrGKyd6RKtP1MIZX6Ln6578pJ3/CTOulve1Gc7TcEdV9P9WEuIWwqFhTaGz
	 eDDugjomWuPSYzlF8E+vdhNwR6Q0eOhvFWQ/sq8eRmt2r1mSx1mARFaYvP0SziidsQ
	 NznvySIDP9Ll6vdRyoV4lXwnpGKxM9kKOsl9gSHfqM/lMtCr4RZYRpjq7Z85Cx6Shp
	 tfoD1frZ+tsLw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	linux-mm@kvack.org
Subject: Re: [PATCH 6.18.y 0/5] Backport of "mm: limit pagecache folio refcount"
Date: Wed,  2 Dec 2026 08:48:25 -0500
Message-ID: <2026-12-01-1-daily-reply-0012@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130130628.389952-1-pfalcato@suse.de>
References: <20261130130628.389952-1-pfalcato@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 6o4w57e9zfw6ah4gdsd376p6ftyffnpw
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0782314000B
X-HE-Tag: 1796219348-700339
X-HE-Meta: U2FsdGVkX19I7ePTp9kHTdXGgJ5l0F3YJhTuqHecNsoIPM8ZSPpTJwz5/J4Vqz4WJtLLMq/EMJrjCFrV0UQmEtlGAHgjvrNMibwxT9sSnjZz7HfdJZop1nlI6h52Un6vHQaKth/3IfCIwPbixk/XSebbE1jaDj3thZxCljeXjjeVbZbNgWTvamqQA+fNS5ZGyOKbR+lohPcCFeMWapSq8umplLdT6deHaaxv4uEZZEe+fAeypZ3wyB8qqsWvwc4ELlj3RqJ1AAzMDpB7SKoINlEQQuHUWqrDUzZvRerTjlk0Lcl+6jsPeoyimbBpXk7plGI+IJKUJeNp1Jxf3mPMl22OL5bTtzAJzcKGbHHcJIdSn6jnVi6o7ZbXAcKqRbZU2gWa8vK48qr5qucaFJflIISlruG3O5Gm4t5+aDx+vxkEoPJRbMNcYfbLEvtSbMWYMIn0Qu6xFj8O8arA4pJFSQZQsvymBp1UFta/GqQyQ7eDl0QW4PdWLpBbHx1Drv0VPzhPAYFtSDZN6G+DxqG74epOpanGVW1UE8E4s8gT6P/0wjRbP/PjDkgIqN+XHLciBmXLZt1wwD+dG1Y/rKtMOzvuaqedHxUBlXn5TvufVNZkFCRtmWTcAM4Wv1EUeb/AUbCOE466wGXgcc0/FmHra+yknUIWHX38ytC9jOycJio/FWPzHodLgF1+kucFvvn5UhBJOCHSzbA1Nb1yS1pKfUpteWmLt4oUL2V+bUIP79P8kPt/Ne3CDko7PIR807M/yBHZkf2usz5fDE76pbiwb1UC4Zl42WAE2FNwkhgtgeaHNJgUb7A5ODrO4UwRp+C/ZZLj6FUmVOLJaYkZANHuiUa6fC8Dv5GybT9tCZK6RTgZO8Mgedq2YI5w3dlnLj1/Vi781G2LWLBLeWU9/yY89/jMztMTCc7NJ50yXP12PoZHiTBdLK4bo5x8hkYF1jCjABxPGZ4Dz2jBsHy9VEi
 0nrWLr89
 5JADNxsne8qoBOKZDQWctFIFBjRtw6ZcxPo2aBBXvx9pTT8pho2ExKMtW9YHVjwvZzsX7/hzXeknSf5woyvbBJ6mxQZIvdE9XotHZkWUmIdZF+bjp+vCGnSbUAUd3T1Parx1KgsYSp7UlPxtDEqzQcdi3d9ye3spD+Ykljcluk61ejbG7Z7zeQayx0azYyeCOG+LZeTyMuuyGG8WSaVIuTByoIXGbB9lcU/ceh1zm5XczMkn/uttahpPtdBF7NxyHwYF+0W0ujnBHUDSrwwc4LSSn96QzW29WEO6Hlc4nSCa3qjxa6Ba0MOnaYQmeXrC0qjAef4JyRo+aAVRx9xduNUjcL56X/qUBUmNgCEMyAOakrVmEUXI8FHd5205fZH20WXkZxsE/kGiEBzl6WTO7yPRyoMI1Ni93LCWSisLvaGnpa5miEazgrbZ1+Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> here's the backport of the "mm: limit pagecache folio refcount" (or part of
> it) to v6.18.

Queued the series for 6.18, thanks.

-- 
Thanks,
Sasha

