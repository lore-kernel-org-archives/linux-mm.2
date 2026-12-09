Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9F2D9606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 01:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTBHoVaZ
Received: by kanga.kvack.org (Postfix)
	id B17AB6B00EF; Tue,  8 Dec 2026 20:55:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC96D6B05B0; Tue,  8 Dec 2026 20:55:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9DE9A6B05B2; Tue,  8 Dec 2026 20:55:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 317F06B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 20:55:54 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B39F71402B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:55:53 +0000 (UTC)
X-FDA: 85522778586.12.29C8017
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 1B6F7100005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 01:55:51 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WTBHoVaZ;
	spf=pass (imf14.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796781352;
	b=Eg1VYmz9XuATVnP8DS9ZqThXSsZNJUcvMAMPBkNGWJc7uuM2AuZlr+JJel/vkP70haOtOE
	+IIJybckEP3LSGP9PXtqkNVkBA4IcNJCEy4NG6IwJGkRLMC3kbnXkcAKoFubVj3qh2MlIo
	76f/M03mbmvRk2m8iByCJ/rcxviVSD8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796781352;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T09wNcIM8IMDpAcYc1btzPFsCvNJDypz/pFzv/EG02Q=;
	b=a29Z/tORzd7jAHe78kKKGmxZGxn1GeZTTGmfIy0pclpwVzqxJ3bf7K82A+/S0HyXPiO3VY
	mZ5oZXLfu+MV/osnfrr9Jj1UjhXSg0rYeDk1WEwLuHrECqDoXm2tD8M4W+sBeF8ZTyooho
	zofXxjRnuYABBi8mnRY0ULV1XmDbk3U=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WTBHoVaZ;
	spf=pass (imf14.hostedemail.com: domain of sj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A549261357;
	Wed,  9 Dec 2026 01:55:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE1B91F0092B;
	Wed,  9 Dec 2026 01:55:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796781350;
	bh=T09wNcIM8IMDpAcYc1btzPFsCvNJDypz/pFzv/EG02Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WTBHoVaZg+XDZCtmbfwZ+r1xRQhbo6jqbGKV//q419jvQrDe8nPmjxVQrh2YbOSN0
	 aJRHPNfspWeIep0k6M4C14tlrzEWjo7DWGbF92lFh3GWhnMZIMM86U34OTfajX6NHC
	 qA6lk/6zzX6MCcMYVIWT3BTvDIwE0Hk3/b9qHbqns6ikHKIreXDJ0moj025NkTJjxV
	 Q06e+1SBM5JEV1011RHW1VvOkxEDAT3Mp6rR6GZbbEB2Zqnz+z57WRFlIJD4SxtHTl
	 Qy6pe9NfYaRhNpI3ulCCFzRLEZzsX6SXekHAkYdqodil1rEN88oOr204w2P9Exq3tp
	 S3r7Rd5URtYNw==
From: SJ Park <sj@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Harry Yoo <harry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
Date: Tue,  8 Dec 2026 17:55:36 -0800
Message-ID: <20261209015537.101700-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CAO9r8zMrJtYBUqETHexegfWPub+QWGFdCCvDxA4K5Ro4JpHO4A@mail.gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 1B6F7100005
X-Rspam-User:
X-Stat-Signature: bs1yr31c3zm1n94xhtaozpqe5jd15aej
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796781351-246331
X-HE-Meta: U2FsdGVkX18Vg6xQd806EDppxbPwXlSkD4J76VUucOXxCFGCeysKlFLpBk8HniR1VZFwrglcZmf4qX+QhXc37Thuk/xs6zR132qgc1Pk3i2JetubB65JTlh6SbnBgXuz3wXBz2COG2dZulqWPar+SuFfpPuAg9m823osr9l28ZPZnCW1zETdBkpdAQg+TccHeNaknDmOLhcMoob77hTMD5gXz0p2/Wykd+EL0lgELauyvptVyU+dzJsJZKHkC2lFLzZXlSWvXc5GPdLMgxdl8LeOyGmj5ZvsCTn1YkGi146+HI3ak21yQ7WwJgrpQa8YFaq34FPzJHW7KTCGgOenhoOdEeyWJIcqTD5mvhGwhLiaSZSqtDnA5Yps6J/CVxSsXjRxDns9wCSCLL7wovCCBwrz2PqaXAmkTjuVDdFlTcd4Haamveg72oPzk4u/nh1tVFZ00jQQYcsig28DdiRS/+DLTVmUq6LPURy8n59yQfhHvgz/aLNODKVi1yBpfQ97HNG1hZGYUvaQpAN4A11CJO+qB/lR+UKBnpJqAemQZJuYci2lZxDuhe1NME1P/ExD1IIFh1FDK7R0+k6awZCv2mTI7icKZIRNaPQccR5sNZdW0UO4/+xke41cx8w8vc0FPL7j0Wu6lcJYOgPCx7EDdY/qrrFFIAHoheaRCkQuOXLzxyq/ZdmW7aUR8XcClQpg8hMkShZcpZz57sCmXVqqG+ZjjfDYztXmDhsei4Rmo4vATKqrVZyTDbUy3Vi20x7saGP1ybV3Z9yDucM/Az3VReMY3PbbKmC1UTmabM5kT8RmHSZfcPEnjvLrs6HtbFQsoaNLdO1TUSgshGNpWNVbRR8zk+OFMnZBQ9A8ziB1+UtxHlICDMFYL+U5ruddfsuc+JG+pT/5eoatvLqLpjElj0MUopcW9DyaQkT9VXVcEPqxtFq76KE5rAo2D/Ig6PlwtGBK+wIEwGroadYBqp5
 66YSnEpv
 Ntm/ypsh38VebdPZghi6TDR+mIpUCgIr2uLL8+yx1pl5nBm0Jf2GV+A26FOr+a0l9KX7Fcjzf5nz22kr3kJXNNzmlBzldC1zyma3Fvf+G9ydwr80eRt4RbVkXyq5806N2ehNuwXx/3FKUd/9JboA4Zvh5iOP730fYcGJn++ggyEpYxCsPrVJSOwZeaK5ltzgN7uzVTGIY/Z8yTji4qqKAYGeGKfRC7W/ceJ7V1mXQC8pfJd4c7GpJYvp6t6p/x1z+KQ6Z+7Ck6OMrbeMMGB46UlNePfOQPJpcp8Aw6SRdbB6mnunCq/NfmH3jAhuBexoFuNYiHg+IAxIg+sHbKBT6R8JvvNvFy18klZ70kduboAOb/JjOL8epAHv17lHhPdo+ZvFKsNcEwz04QpgWN399D2BfhBZ6VkyUp/zj2+M2y9tYArs3Q0A1EUOlfWNYBGx9FLVGEwht94jpKr/sTKhT8/rP7fXa2PsqjjEIgVziJxzfFjGAbKkpdEYBtcBKDAVGeQy2IdgSOZPUInKZle5hH/+OCN3L0gSOArTO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 17:14:00 -0800 Yosry Ahmed <yosry@kernel.org> wrote:

> On Tue, Dec 8, 2026 at 5:13 PM SJ Park <sj@kernel.org> wrote:
[...]
> > I'm not yet a big fan of guard()
> 
> I am curious why that is?

Just because I was too layzy to learn the benefit of new things.  That's the
only reason why I'm not "yet" a "big" fan ;)

> 
> (Thanks for taking a look!)

You're welcome!


Thanks,
SJ

[...]

