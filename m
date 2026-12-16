Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20D54606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 21:58:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqY6K887
Received: by kanga.kvack.org (Postfix)
	id 41DF86B05BA; Wed, 16 Dec 2026 16:58:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3CD8E6B05BB; Wed, 16 Dec 2026 16:58:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2BCB96B05BC; Wed, 16 Dec 2026 16:58:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 02CF66B05BA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:58:08 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5B16C12010F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:58:08 +0000 (UTC)
X-FDA: 85551209856.10.493B4FE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id C136E40007
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 21:58:06 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mqY6K887;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797458286;
	b=sISGivgOhbo44DIutiGcx6R7xrHqDjZFxQIdTY34s2VFm665dGGu7WGKrHxydEfeNhj+0r
	fpy8zsIPtIrPLYaQ/4FLY1Uqd5uX7JfXt/YrbJzkeVF1njcbQCkFSnygG6vmdn/kp/zxSA
	LgfgYrYgr3vcYxGRp7kEQbwJFfnAL0Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797458286;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=G6ML7KReew4GNj3qds+d+nBAGoaFNFrilWm7TA+bFTo=;
	b=jCkLZnAKgDhfMZiMLgNeBO5zI2zyu84EHeofQC5M3ZG+Rl4KU06GXakQI5mmk6I+QGuzIL
	ajWig1uqIyyyd8I7Gs7/wevWJjuN9lu6/FhPqNEsXojMItTA69/DMsmfk+NyVvWEH+UPSg
	t6lvNqCFcFMyN0Tbj8fb2cMJJo/52xA=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mqY6K887;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of dakr@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=dakr@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B1B80435FF;
	Wed, 16 Dec 2026 21:58:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2CA61F01562;
	Wed, 16 Dec 2026 21:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458285;
	bh=G6ML7KReew4GNj3qds+d+nBAGoaFNFrilWm7TA+bFTo=;
	h=Date:Cc:To:From:Subject:References:In-Reply-To;
	b=mqY6K887hRhh6z8JFyUSi+HKteD/za6PJOyZMXoedkISQNQGQ0XAOc+ksK6YkpwrM
	 1xopRLr1sPvBG/QajVzuxH733qjBN5a0LWNOBrLAiUZQ+SgWORiEMEw+eA47Gb2rR9
	 6yWqJhvFm6hG4sk4ICpT/upOnWAj1wJ6I//1S7Pmh1ykwO8uO68e2qkisntOONNEog
	 fnsFYz7kB3UBVgra7E4RYtBI2UYkdZmyDO/vOKcEYoJ1cCO/3sz6qJ4r/oGMLSw8qh
	 kyyu6Hl0gfTgEHeuTRwaKKn1bLBpFhMd3lGVNri3PcEToZIqrNjYTSs3GkO9bStHD6
	 hrjJ0wsqgRyRg==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 22:57:55 +0100
Message-Id: <DNMHS49P9L1X.24FRKECZKP438@kernel.org>
Cc: <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, <alex@shazbot.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
 <linux-mm@kvack.org>, "Lorenzo Stoakes" <ljs@kernel.org>
To: "Simon Song" <xinmengs@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v7 7/8] rust: pci: add StandardBarIndex and
 Device::from_raw()
References: <20261215012447.2730289-1-xinmengs@nvidia.com>
 <20261215012447.2730289-8-xinmengs@nvidia.com>
 <DNMGANF4EAH5.17YNEI1ZWS6F5@kernel.org>
In-Reply-To: <DNMGANF4EAH5.17YNEI1ZWS6F5@kernel.org>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: hgp6skwdahrhr9jhu49b6aqcc3nh7hjb
X-Rspamd-Queue-Id: C136E40007
X-HE-Tag: 1797458286-930476
X-HE-Meta: U2FsdGVkX1+C3p4Xq/bCytSq51qG0BuwJjTn3fVtrb2HF/gsdiaNbVwyOj/9YqmXZu3slcb0dJwlmK0SeaxYIPkG1Go+9tQd2nqBj/3TPTtJB7zvPXaP8TbNMn44UcoDuMbVkxD2AJHN8syhgCoAsTKfQsW8PnTxzWGBbxOX3cat+HwTdKSVBrrHz2L6DnUq3527Yt3tEZ7ynmZhmQa3TBrCezTNPyzBgj6JyL13+p1XlgoxOeZmImLGK6vD25wb9lZ5CGdztBmO5fXbSBcTaY9xOkaHwGDVAWxUyqcv+8jW7WLdRHdMKveOiWi05pFNm7shZqSYhKsOTllz01G0canvQf9OmHs58qvf3rkTh5uEy9PPqkbgFfMkxtOgRuIwaL91bEN/JQeXYdJSniowP4Qv931uADu8rkpG1ONF9jJYjdNmSSW+wxW7avEKDJ8+6jHg6KwZusHVJiubQWhxXfs1gfS6W36NAXejx1hOTPJziLqc6D2kYtS3WGLLCOXRTeS2cnuBQ4QXwK9PBmMkbSD8knanlgWhesBkrpGFTS+1FeJAojv/674yVPRQM0NdTjNMSR/ywxjUO0OCAWHd5XRza4TigNC2X7MT79OAy9+SpoPyTIfhJXt7rV3msgboZ3rLd1FeVQEYZhrFsmIXC33wuc8/XQNCN0Df0+FYTE9VPFkB4WbHAWZbWHBzCAtXOV9O2+4GPiDWV0vi04vKxab/tcVBPJS7BysutX4bpe5EFx89AG7mWqCAJ3qmt0AcXKoHkwn0Ntr9KvWRbzZkWlFzuMXjpT7B+lSu/RsIFSsOXbBbJuDYFVw9wFoDxtiJTzYlCTH5dFggY0q3vVjcA2lyWadY3QY8qubNbphy3n33FoREMvEdX5BMpgCwUZV40RWwLzxnnMsIbKLMubbaexhOoU4Gp3B67VB7EEkF/sVuaNsLoGBWt+nb7PzbH6Ni9dhCJT6OqfJJLBhpWIe
 woqpB5yj
 JxqajlLsnYZPNIfPn22T1rbd7qjBdBlLtnKzXwUV/sn33nBrPIY20iAsOT+u0TfD0hxeanio3QCKP805NgC8hpzGD34f8WajvdTG3QD7u5tV9//D08W9FfZt3hVi3cRl/tkeA9nGPHwUvukqWzVJc6YekdB4Lv8vQgTLRxLWA4VES4o/xBB9vXSP6aD9OMvWSX4yxDqxDydRMWrgs9qo3c6XFqgseZcXiKJ8uDqp3lXh8z6dcdOGPGf1s/aI+LixkAbteBQbno3JOQTbzssV5HZDA86zsYpcxV4SbQKhs2JW1dyPiHlP2NOlC1lCBOXV37o6gh/ResoGTgluFR/f2oMUB2XWF7RkHcwoLfEboaRFQ3A144wEIzWbLnrnMljwHOkrengSqynspNUNaQ+lc8KSDFd80/xE/0PtcEUtMMJn1DYC10Drztx/y/qrlqmp/3vokPVnjHuq1G7k0jHiEhx3qXk03M0O+XOQOne+ldQ7Ls0ZOubJyrdQr9sWsArt71RtKuMsVqlzVjOV791fJhX3378JxPv/ZDrAg5KCsROHfk/hgspevmUgkxrrTKelYyV+Z0UT9yZrVWKABKzDvdKZVSDchbRdL4FmUuVnC1slwCpqHemaOpIOE/JH+d+MH6E+l
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 16, 2026 at 9:48 PM CET, Danilo Krummrich wrote:
> On Tue Dec 15, 2026 at 2:24 AM CET, Simon Song wrote:
>> +    /// Returns the index as an integer.
>> +    #[inline]
>> +    pub const fn as_u32(self) -> u32 {
>
> I'd rather name this into_raw(). Also, most PCI functions use int instead=
 of
> unsigned int I think.

I was looking at C functions, but I think this is for use with Rust APIs. I=
n
this case I'd use keep it as-is, but rename it to into_u32().

I think an unconstrained bar index could also be a new type BarIndex, and t=
hen
we could add a corresponding From impl, but this could be a separate follow=
-up
and doesn't need to be a prerequisite of the two remaining patches of this
series.

Thanks,
Danilo

