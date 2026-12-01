Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D645606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 08:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=luvPdapW
Received: by kanga.kvack.org (Postfix)
	id 0DE4B6B05B6; Tue,  1 Dec 2026 03:58:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 08EA76B05BB; Tue,  1 Dec 2026 03:58:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E99DA6B05BC; Tue,  1 Dec 2026 03:58:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C92026B05B6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:58:45 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 5FBD440928
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:58:45 +0000 (UTC)
X-FDA: 85494813810.14.E7CF9CE
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	by imf03.hostedemail.com (Postfix) with ESMTP id B12D620009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:58:42 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gondor.apana.org.au header.s=h01 header.b=luvPdapW;
	dmarc=pass (policy=quarantine) header.from=apana.org.au;
	spf=pass (imf03.hostedemail.com: domain of herbert@gondor.apana.org.au designates 180.181.231.80 as permitted sender) smtp.mailfrom=herbert@gondor.apana.org.au
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796115523;
	b=6DHLT82grDGP0NrMCMrqjwQqFGWEk49Lf0IovKwKj9DHKPef9+uPQIbaRRxZp1ZN5LpRMW
	P8xacFRIxTz2uMXe+KUDXgCV3SPcB3XeNnkw0tCXn1h0KJfLUPB9kUbMZzL9WoI7ZKdK7j
	uxwrH7hxhrCihcxPhcXTSUD3k+soLkg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796115523;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CPGHux2IJrOQfc7qjQFqiCR6vXVwOtmP9UkQmGolmBE=;
	b=tZAKBMKd9c4PNFbuqALAjayrIGMDQSLJEn5Lp35t5wu66yXkeGGVVY6xsM79gJB9cTSp0J
	X4fPATdsdMR/nqgRsAK1Ngj1W8WEkyf44zi3yOT0O7FODoHD4NhqxhfVpscT97kbGrESPD
	Hd9ezvDhBe9HW3KPP4FLRM0y/jbUtss=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gondor.apana.org.au header.s=h01 header.b=luvPdapW;
	dmarc=pass (policy=quarantine) header.from=apana.org.au;
	spf=pass (imf03.hostedemail.com: domain of herbert@gondor.apana.org.au designates 180.181.231.80 as permitted sender) smtp.mailfrom=herbert@gondor.apana.org.au
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=CPGHux2IJrOQfc7qjQFqiCR6vXVwOtmP9UkQmGolmBE=; 
	b=luvPdapWHJ8JMd33XFsVK7y62CxUuT3wAzbwzy3uXsC0+KqDNz8rS3pLkttbOwu35lN695+bnam
	SzeU/hSF2E1DMTjcnAtQhvNzrdMvTYq19HVKvXMNOtDY7S0rd4wEqQ+HZjhP/vfT+dNLUu2PXskdS
	Rc2Gxqfvqauzl/oNu0zZfNy/XjtNimpFGDXqw8Fssw0DoFCMeu84ppqQe3ASc8yY5vRZ4xAS/bkh6
	O/Xg280Fi38jN8OFygq5YeltZOFtvlAcd7nOqGvlXSE3mtL/ty7ljW5vi+G8gpTIVJyU4NfGRUW7O
	cc/yu9CwcKiU2SjwBOS/+ywnqzNnrV1/zK2Q==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xYJgz-00000003t4W-2KR6;
	Tue, 01 Dec 2026 16:58:30 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Tue, 01 Dec 2026 16:58:29 +0800
Date: Tue, 1 Dec 2026 16:58:29 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: netdev-bot+sinfo@kernel.org
Cc: Uladzislau Rezki <urezki@gmail.com>, netdev@vger.kernel.org,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>, Michal Hocko <mhocko@suse.com>,
	Baoquan He <bhe@redhat.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	Marco Elver <elver@google.com>, Michal Hocko <mhocko@kernel.org>,
	Linux Crypto Mailing List <linux-crypto@vger.kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Thomas Graf <tgraf@suug.ch>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, maple-tree@lists.infradead.org,
	Lorenzo Stoakes <ljs@kernel.org>, Chris Mason <mason@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>, stable@vger.kernel.org,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Jordan Rife <jordan@jrife.io>,
	Martin KaFai Lau <martin.lau@kernel.org>
Subject: Re: [PATCH net] bpf: udp: Do not call kvmalloc while holding BH spin
 lock
Message-ID: <aw6MNUL7T91HLKZF@gondor.apana.org.au>
References: <auqtTjXhD8is-y9f@gondor.apana.org.au>
 <CAHk-=wiE0KG+jkhmJWifXuAVivtB63WCWtdEpGAex7-T0SHd2g@mail.gmail.com>
 <aurAxRpCwzeyXeVj@gondor.apana.org.au>
 <CAHk-=wgPvbYRcKpQ8WTH-EYZRgMG0KSH+cZxY5-Hyf+X7JjWsw@mail.gmail.com>
 <aurJZ81qnbiHH_P1@gondor.apana.org.au>
 <ausS3LQNkdc6lBy3@milan>
 <auxDm_YO4oACA_d2@gondor.apana.org.au>
 <auzOjphJ8DWpXwUy@milan>
 <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
 <179611528924.3305.7865859927988530147@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179611528924.3305.7865859927988530147@kernel.org>
X-Stat-Signature: hbd4ygtxof4wezbf1oq5z66ijjy8ddof
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: B12D620009
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796115522-884352
X-HE-Meta: U2FsdGVkX1+BoQ0qRtUqJtkjZoa5VhQIAQFB8+T4lZ1A3JziHJGki/ienl2ybrHN1QSk231gEOr/MYflMPENyBmT4ykUiUp8GUBg7Ql1MjF4oNoXIW8XXnUcZeI116vCbpxIjtXfPYUCccR3HEUYyTFmyqshHuYd+m4iZMXkg1Bt75TQ6c7YIWidMKaP6LIr9bvan/ibYRIvX4WM+rDvEF/Clhvvwm5juVd8O9CFcq5HBXQM0CGsSVU2t2b9aBS9F+dF1Q3JZYkkl1u3+cvig7Lr+Qj4yHBm5WIgkeXXkA/W/wKJ91E0MbytjvysfCF5vxK+1ZJSU7aJRiEX2kk7xt14yhhe2wnVfCbeYEMaiehNkNxehzpsd4hdY9fscFPagiB/t8+jM79lVa9H3T8xp/zK6lEX95euBbwLYNMGoCfmN2EJlmcdsKFL/B0ZV+5uytfrMneJd9v5c7+QVOuH2Ya6W6yiNM1RyaeCiS1HTSeY8ukDIzPJ+GVCBkAKBuWO4wKCnSCTHWdTRTB9qJq+I1HMS//f1dbBXXJsMW427UyHPrv32NOZONDs50+9UM/zP4GAQb/o/S6EspaF6eWBaYplQ5woPZIZOhOOJqtDibAU+LLmq5P17oL9A5IR5wTSx7l2QfcEmwjgYenD+KEVY1AZmhFYqz8I8eQx/nIpncWYlN2nrWkm1tnotz8ewNKKu42ucFUX+s/qMRaa6dlQJnTEg7ZzeavcRv4BI5Pyce/CeYYBV/2MkCdxlIcdplNBefbN/a963IBECo+bdG672ThD6hScxKSy/RizvMqxtSSeeIJUQhzLrQ3fcaGGZ5J8agDEefxer92AZZ8RrMXafWIJzSzL8UrTZk7C1SCacwtZSLbNmH4/EGRK1SrRHkfeSfRAjwgZTvI9mRdds157GADwvK3ErA3F439OQiikH9+RE8bp0wb2ftzunow+jKYl5uZfQfLaRPs0KnNiMW0
 4pJyK/yB
 WpWI2D57CP2+DXKnX9CS/Le7Hbj8Qnuuxa+fPoiyBhqnxQmbfzywCpX3I+dTjvviMNs3CHbto/TP1IcYry5/H0OoxLXNQMQmdy+k2y8jM4E37aaX7AtL0x4OUGYFD59KW/ujIPxWU5t0fwCqxKggzxEB3CgJp7vHoAfIbfuWFya6cJ6Ez56K76TQyU0R9kCdjN741pTRiZqS9re6siDg043kEL9/tkE323OQYQ8lUBJKOam1Vu6Cf3V/5Xp8HT3kpWxsivXeGuKVsVtJXjbLZvMXGGH8KcWk8L1HUU9duBYqQ/ELR5/1G2QX38xGmcX/GxmxX7zjvtiZLfpYrZzq/3zKmFRxvxOxsz9Pi94BU+cecOd/3w1zRhpVLpuk+92UfqKvVBBfS6Ax9kESqzRMy3PKWHugd+YF4Islf55qiZge+GRHC733vZ0iNnvYVCtXmQ7rCKafEZOCxow6wvBMShxwpwCYyAs/KSp6x73/g61qi/FsfD4SrfmMTWPBPO9ZbjGnPgGK/ORXOd9JBPhlEijvpQ0Nu1N6UCdJEmBQHiktbJE7wP7+RFxYSNF4l1F/+gsFU5QetlSanB3g=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 08:54:49AM +0000, netdev-bot+sinfo@kernel.org wrote:
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

The same issue was triggered on rhashtable.  The UDP bpf path has
exactly the same setup so it is vulnerable to the same issue.

Cheers,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

