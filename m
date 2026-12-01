Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21E7A606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVUs0406
Received: by kanga.kvack.org (Postfix)
	id 38AE56B05BB; Tue,  1 Dec 2026 10:45:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 33B326B0601; Tue,  1 Dec 2026 10:45:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 250CA6B0603; Tue,  1 Dec 2026 10:45:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AAD4C6B05BB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:45:37 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 330F9140EEF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:45:37 +0000 (UTC)
X-FDA: 85495839114.19.EDDFC8A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 6551C40004
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:45:35 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kVUs0406;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796139935;
	b=SrXe2olg8DtJN6tHfPURpAfNUkHP9KjFGiudV/+22Li3pvfPOOe9fNg0adFuQl/p7bwW2G
	51OVB4Fv6Umb+Q/v9w8EWdA9qRGbK4ZWofBx0Zdl81rRybAOEUewfvrAfl6jEOgUAAlMQO
	pBe+RAjgHF9Wgw7tYMFYVfnOjVvIlI0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796139935;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/frlHG0+qCCcPheGsDGnAmLuwT1uNAEU0HLvCL7J9fw=;
	b=4S4HZM2x42ysQttIkw725r+p1/L7Ca/sMtcIiLpPJUssu0BjNDXyuX+mYYcbLyVFhktbdb
	zX1O4r6D4BuNuqXtD93rTK/NP1xBDE8RZoHZe2RiIP2a1OhxEPnOfPdXp3usCED19wuC6O
	Kfpenh0uh/EBPFXPZv252wcJqhOWaYk=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kVUs0406;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of tj@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tj@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CF83360E1A;
	Tue,  1 Dec 2026 15:45:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E28461F00893;
	Tue,  1 Dec 2026 15:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796139934;
	bh=/frlHG0+qCCcPheGsDGnAmLuwT1uNAEU0HLvCL7J9fw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=kVUs0406bejcPPp+v0fkh20LNNWh1jBy17d3IShC8gTqDuqUm/aYqM6fwtpsjErS7
	 QPlt5PElB6sVTqSO2l75gCwhWRHEPIKk3UIS54oN89S6kNZiX65D2pwjNd36Rx9egC
	 377y0XIJI/EG3W3lQkhIx5yME883R51gYwFIiQbhbzrQPseZpVlMJ7XGRQe/Np4Zre
	 1Ed/PcchV8e1e6+HhWBaOc5+7vuM+awOLaV1XuJ/OKqWGAM7Em6XMbrhV4Z8r4pJqR
	 28sC5Wpq3QAv/92H1LJkkKr5AVZBmjvKz7alMt9+QfXbw1XbwDcaRHy+pdJIguWrIt
	 osx0GJUeEe0IQ==
Date: Tue, 01 Dec 2026 05:45:33 -1000
Message-ID: <b9ac3c605d744707ebf12e14ce07223f@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Cheng-Yang Chou <yphbchou0911@gmail.com>
Cc: sched-ext@lists.linux.dev, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, "H . Peter Anvin" <hpa@zytor.com>, x86@kernel.org, Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org, chengyang.chou@mediatek.com
Subject: Re: [PATCH v2 mm and sched_ext/for-7.5 2/2] sched_ext/idle: Skip nodes without CPUs
In-Reply-To: <20261201091829.16311-3-yphbchou0911@gmail.com>
References: <20261201091829.16311-1-yphbchou0911@gmail.com> <20261201091829.16311-3-yphbchou0911@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: 6551C40004
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: o9itisrby1zg9b4nfw3r7xr96d8ss4ki
X-HE-Tag: 1796139935-340742
X-HE-Meta: U2FsdGVkX1/2N/eqjV1+QWFKQY7QlaSA4h0uDUN+J+k+F98V07K263RPhugSCZ5uz2ptDC6EiXc+npzvta5jdrqPI6NpXEV/jFKAe461o0Vv8fGs7DdXcPFqenIvqJMV2NKn9lL18mWjzXBgD1stpWRlKvM6XGe+NKxPYv8+INbru3v9AB5S4pdFXOtqU31p3JoZAFJaJ1gV+kJWuQcYvMh7D8ClYQDvM+njFU55c3qF5ycFe7LS2NW5cCbbMIZUrHzCTfadzco7TT4/M4QSw8xHJEWdE731P5ZXLJErXP/GAscSCV2albVcgHMvNHjlp3gBZyBq9WvD/cPCHw5nxdifPIlhwtLPYfDOXi8MdK5Mv0FP57DtO1HsGap40ja/44QMlo5qmN031vk/j7OCBb3e77MfkhierCBSrR5Cvf7ekNoLEON8yi5R4h4CR6/IYWck5l8p8ngMidYwKkPWPeYsk6Aj5CvraCvtxxebTlyPHbIXknaDDasM6VX08LoqXgPGFiwoDNUNP3hXLVZcmtI/9/RDdr4JVHZz8IVkHu+HxOY6Hl8t+Wk7x9Ja/AyeWKQYJO+vY+c0YWUh1O4OaTG3y04fk15b8qoYleB9b+bsNPxIz4sIO9n0hIM7xr88GKMr3KUovLw7M+GevBoOvlzvb65fh1+7MlIxLp7bgGj7YNmD08aplOHl6VmbwYpgdiSqrzFk6/9XWN2bHBExyXSpzKIzQyBc42Uvdn+Gm0NGbaa/UalOdU10m4AUXhutsiy35oMks/MAyfv5VXeIk/J5ivj5ymc2vIUdC7rHjzyfqRt91wukQDl6/MgQ2d8Zdx1iWBY/5SZNTz3ChPoyPZR7vMGj36mEfCs7YyRoT5IqXDI67RQMtbhpOIs0WSC+fB4ou7NsyA96DnA0SAZ0L+Fr2HfzIeU4XRMVIB8rf10Ubok7jQ7mQxIIR1tno0z4+NMDEcexAZtidxBsEkG
 xVuH2F22
 OdlLyAfpEcwaLJfZriCuG0ICv8gI3DpLYrn+ATVGExK8ZKE4d68EDNAmfZqJksWIYd/WGHAFtu3xTxR2Q3+WC/2aLbHRbDTkyHCsDHewu9gjDyqZrm3bmtV01OfOjmZBWTyIc/ZqwDd7GKHGi+r0hIuYA6vMBKBaeS3jyMmepG7l4Do3f5yck/u7Sir+bnRB1Hpzrh8xuMjxyLfvJEag6ody3jT0bpJSleAACzjzwHa00dz2PH6gxpSZlEU5Lp3DV2I+8aGrvYTLXeV04KL0whlWkH2m9m3lRfYKxilJ8CUCXodWPOco588SeQhDUXrqWRItgnpxpoGnCGNhWePo8Dgbr68QmrpCYxAlnzWl5lMyeBBcqh3lZO/RuY/Ywj1GaTlRNvM56XlEuUzk16H7i9K6wUonJv+AVt7ye6sY/gYONTR+C8ci0T0sgjceUSPV8zGvChO2D/nJUlze4q2KOtvm2KnaJ2IBIH8bOuuxVDWZNmZqeuIM/MS1/O8EnfWQl33SlEfRAjAvDAHlvk8hNo51PkA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied 2 to sched_ext/for-7.5 with the benchmark paragraph dropped from
the description as the numbers depend on patch 1.

Thanks.

--
tejun

