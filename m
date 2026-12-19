Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06E35606A32E
	for <linux-mm@archiver.kernel.org>; Sat, 19 Dec 2026 02:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhGEYCXm
Received: by kanga.kvack.org (Postfix)
	id 5AC676B05B0; Fri, 18 Dec 2026 21:26:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 536506B05B1; Fri, 18 Dec 2026 21:26:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3FEAD6B05B2; Fri, 18 Dec 2026 21:26:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1C1E56B05B0
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 21:26:42 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5B63340AD3
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 02:26:41 +0000 (UTC)
X-FDA: 85559144202.08.3D8572D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id AC3452000A
	for <linux-mm@kvack.org>; Sat, 19 Dec 2026 02:26:39 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mhGEYCXm;
	spf=pass (imf31.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797647199;
	b=xOlwfnsPn91yGdaxAATLPBHILlifKzWINBeEaFsGm776Y913iJqNreFXF8iQ86W1BExLOc
	v8olREfAC93XjxK6GO83qIZYYMihPigu/colgR5cEVkz6fcHnl90/uuug5ugSGz7qF+o+6
	bmXQ6kAGiRxKfRSa3l9hOMllOVQzi4Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797647199;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pM5Xtpmx3yHc2fYJ6sBNhNzL+Lo5FvX5dvXkUoWNLEk=;
	b=v4p4emfffMlC3UOgPKoWLKjs7cbBfqaCFnshnBM4Ce5edJukkKNnvzRsx9earyk6/33xc1
	v/o+9kbdXhxYmO7T1E5V+r8o490apUzw6Jv5xNvogqbqRdqB56/XJiU3uUKEayy2OrFnXp
	ZJ7N2B7/QG2B3ZsAnQuhktI0/Iqh42A=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mhGEYCXm;
	spf=pass (imf31.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D180860116;
	Sat, 19 Dec 2026 02:26:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E2651F000D9;
	Sat, 19 Dec 2026 02:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797647198;
	bh=pM5Xtpmx3yHc2fYJ6sBNhNzL+Lo5FvX5dvXkUoWNLEk=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To;
	b=mhGEYCXmN57d35QPO/36YWI7vyVqupiyqQ1rp2H92QlW4Jf7bkjYy3v38T8CtW+f3
	 li9w5qJ983WPJprs0avbRxExnSBluNNWwKT0YRdrnSOlULwfcD2/JjXbAttSKyvJjn
	 hiDee14c0mlcE0sA3q9aVo0ugHANBH3tcz6VAjMAkcDgdzheYHRDdvhGN42Fl2C5/M
	 8HaxNX1C234MMkwAu//NetyRB0cHeer1v8LJNiPwJmsJ2v5TGC60rHnQtUaVnyxh93
	 kEmouEhbgA0CVp2NhBT74BoF2FsRnMNuLoy/6k1kjYQqEkPMzn36ptNFbf5LQHVl2C
	 zMZ3enfM5bk5Q==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 21:26:35 -0500
Message-Id: <DNOCQWWQ7BOG.3ARMF2DWRB411@kernel.org>
Cc: <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>, "Dave Hansen"
 <daveh@kernel.org>
Subject: Re: [PATCH] mailmap: map old mail addresses of active MM
 contributors
From: "Pasha Tatashin" <tatashin@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>, "Alistair Popple"
 <apopple@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Andrey
 Ryabinin" <ryabinin.a.a@gmail.com>, "Anshuman Khandual"
 <anshuman.khandual@arm.com>, "Balbir Singh" <balbirs@nvidia.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Breno Leitao" <leitao@debian.org>,
 "Chengming Zhou" <chengming.zhou@linux.dev>, "Chris Mason"
 <mason@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Christoph Lameter"
 <cl@gentwo.org>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Davidlohr
 Bueso" <dave@stgolabs.net>, "Dennis Zhou" <dennis@kernel.org>, "Gregory
 Price" <gourry@gourry.net>, "Harry Yoo" <harry@kernel.org>, "Hugh Dickins"
 <hughd@google.com>, "Hui Zhu" <zhuhui@kylinos.cn>, "Ingo Molnar"
 <mingo@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Josef Bacik"
 <josef@toxicpanda.com>, "Kairui Song" <kasong@tencent.com>, "Luiz
 Capitulino" <luiz.capitulino@linux.dev>, "Michal Hocko" <mhocko@suse.com>,
 "Mike Rapoport" <rppt@kernel.org>, "Muhammad Usama Anjum"
 <usama.anjum@arm.com>, "Oscar Salvador" <osalvador@suse.de>, "Pedro
 Falcato" <pfalcato@suse.de>, "Peter Zijlstra" <peterz@infradead.org>, "Rik
 van Riel" <riel@surriel.com>, "Ritesh Harjani" <ritesh.list@gmail.com>,
 "Usama Arif" <usama.arif@linux.dev>, "Wei Yang"
 <richard.weiyang@gmail.com>, "Zi Yan" <ziy@nvidia.com>, "Pasha Tatashin"
 <tatashin@kernel.org>
X-Mailer: aerc 0.22.1-11-g2477b438ad1f-dirty
References: <20261212-b4-mailmap_mm-v1-1-b055c6e0c1c3@kernel.org>
In-Reply-To: <20261212-b4-mailmap_mm-v1-1-b055c6e0c1c3@kernel.org>
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: AC3452000A
X-Rspam-User:
X-Stat-Signature: sgfch1m6tdeniswakdkb8ujk3izcexir
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797647199-67922
X-HE-Meta: U2FsdGVkX1/x9yqlPaWYLKqlbgOqshAPCheaB/AGrIBv8PHk2lwJJ1BQTLqMH3QGU8DLUa6k2m1ftG2XmejY1aJj7cxOI7L7NGmjlFJPUK4yjzK4NpTwNG4HEdBPeBSNwMSPSiRYanPjPjdKqVDhsdUQLTM3pj9CunNUdD5lTOOds03jdW0NVdJP7TdfCB8rxCQ8aEvs8jIS5fytaxzb9+boJBwuFyMmIPk5W3r9i50oOSIhN4/YM5It10qQIsWb0/d0LKMb3eyv9dnp/PTVyrtmgqfxVZqNqXpSkvVFHw/iom/22N6Ej97ZE1etx7UGuY6CMycezyr3P6Gqkdjp1h66PUnWjqqEtVjO+sZUGP9yhwou9N2zvUapfBv/U5JYnJ+JhV0g6//KbSHcjmXbJ3r5u+KSfI8MfmjlIhlTr6hvSJHTyUMPR2vtHE6dZ3jUjLdSZnwXBng7W944RKP8MeipKhs9AeYV2x5K8ME86E7Ze8lUwYz3sTaXFrGDROLLlPfdM9kcHJH0aAFYvxeMgVS0MbafOhZOGNhH7g9wO0dBh8hBg2B/rSvXnKkpo9xjDt3eZj+zUZkKY+tiE99s7/lou68vbsYB1f19YtFIEedX068VxGYu+Nbkz9NGitIi0CJ5Dff3Csbz33j7avAKiHcT6FUhZZ8H1eF6k0KZF2h3NX+dloTjCEPZpYU3zh1DIvlI5Rv4TUt4F79aEU221Cr3m4CC+QrIzMNgi2iiAgF4zttBM0aQLt5u5PcT9YM9m61xknEwe4ApfEkZTllVnXbXPDWGpwPl3toNxxDzqb2FFlw86fCnJjecAnigMUv10jADttJUOKm4TiMtbWloYSJuDdr9MfmO2hIasI1rvM1pPtUWbOfAyebj6PF3YZiPxBSBWLNapwv3pFZaH2k8jx89BBrMQvKD2xYmCMgpedge1XU8sMw812Tb/qxfJ2IeS5WlqflqVC33KZ7ZRpA
 8WC+4CV8
 AK053G2Huc9bpvpcdvBh+B85iGNaNmUFLTC1HWxktTs40G3HxACywPgiTOBz3l9Qf9SZXqlNNodse9Vf3SVM9togl8cXcfTXa8DA/Hx8Q2/aK152hd9R+Cz5eAFNv+pmKgiMe2o84bAG1GZS25e9+2pdlUrm14AXUUeAbiEqlYkvLqJKRUzxoz69j/sbovAj/ismzC0YyX1f0RwUupq76rvF+ah0hEaKPBoDk6GeQrtnMWToeeugLyx0zBVCGQTaMHxjv838wjkRImIiz8QMMoolOLmRonK40uCi8YffddpSWMMtcg7XOMCZn5F2tjPQfFqyETxZQipz3YGmLD8XiiWJusUXFXKcictuIpVvdXmsapyOjwune0esXOtuEAJkKPOEbWINedFKntXHtnFmDlHcCZsbl18AvPKz6hgeQX6K5g4yt1Lmte7Ax14+OoNpsaVVdzh/osqk/bmYkrRRbUXHFtMzecNNq4RLUTL3JyiwIJrqnS3ZVFz5GW6SZ7XV91Qi7q0ZeV0cei11Nif1mtaa5kt/b23lhyfNUKAcfKkupUBlhnz2YidSmnQRU3PbGeMpRbLXN1CWcQbPPYXmZ4m7cG7uYJw2u+FtNAT6MjwlQADhWWDBnLQptQLyMWrXI0i1IHRkqIk0KybY3HzERF7DF7b06yLNDvOoEMbQnfZo/EgU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat Dec 12, 2026 at 12:47 PM EST, David Hildenbrand (Arm) wrote:
> We are missing a bunch of old mail addresses from active MM
> contributors. So people get "surprises" when just using "b4 prep
> --auto-to-cc"/get_maintainer.pl to get the initial set of people to CC.
>
> This seems to be especially relevant when fixing decade old bugs ;)
>
> So let's try to improve things and add some more translations.
>
> While at it, fix up one of Harry's entries, which still maps to the old
> Oracle address.
>
> Acked-by: Dave Hansen <daveh@kernel.org>
> Acked-by: Balbir Singh <balbirs@nvidia.com>
> Acked-by: Alistair Popple <apopple@nvidia.com>
> Acked-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
> Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
> Acked-by: Usama Arif <usama.arif@linux.dev>
> Acked-by: Harry Yoo (Meta) <harry@kernel.org>
> Reviewed-by: Hui Zhu <zhuhui@kylinos.cn>
> Reviewed-by: Pedro Falcato <pfalcato@suse.de>
> Reviewed-by: Ritesh Harjani <ritesh.list@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Acked-by: Pasha Tatashin <tatashin@kernel.org>=20

