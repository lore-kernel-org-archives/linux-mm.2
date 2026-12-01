Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F1A2606A32C
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 23:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gondor.apana.org.au header.i=@gondor.apana.org.au header.a=rsa-sha256 header.s=h01 header.b=FOhkTqDW
Received: by kanga.kvack.org (Postfix)
	id 22EF76B05EE; Tue,  1 Dec 2026 18:18:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 207136B05F1; Tue,  1 Dec 2026 18:18:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 144336B060F; Tue,  1 Dec 2026 18:18:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E70A56B05EE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 18:18:27 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3499E14011F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:18:27 +0000 (UTC)
X-FDA: 85496980254.29.4B26D74
Received: from abb.hmeau.com (abb.hmeau.com [180.181.231.80])
	by imf19.hostedemail.com (Postfix) with ESMTP id 7C1431A000D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 23:18:24 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gondor.apana.org.au header.s=h01 header.b=FOhkTqDW;
	dmarc=pass (policy=quarantine) header.from=apana.org.au;
	spf=pass (imf19.hostedemail.com: domain of herbert@gondor.apana.org.au designates 180.181.231.80 as permitted sender) smtp.mailfrom=herbert@gondor.apana.org.au
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796167105;
	b=E8m6taebTGHhR2OC4nJW3mWrTg2AfCoXyg75bdLi4ohShQtkiopo4CGpTou4FFnMFvfgCM
	wgtoQ2/eIMmIFbEmfzQYoVz5wK5Lmwem8TwKtToSJ9O7bjGS8p1Ym7nG3oBDSTN+Gq6mFd
	/kC/ZchsJo7drgCwz2DMU3e8HtgFgCs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796167105;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uCfOU1H3Sb+u5HmQ3cpODRWHDmONLNVFKckc4P3s99w=;
	b=6iqEq6hU22DVjSmVY4JkQqIQJGDW7mGNyibleXcdbvwYAqeV+yf3vlgSXtQUUlemMLhvIC
	YMqkittKJ6JIbDk/b0PPsSPMnDbBm+VNBTQkfI5g3kV3Pc8G8IlKlDPh5x7UAZDOy1Iujw
	Cbja8DCNBG8khqjMCXHQhpO1gDGmnhc=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gondor.apana.org.au header.s=h01 header.b=FOhkTqDW;
	dmarc=pass (policy=quarantine) header.from=apana.org.au;
	spf=pass (imf19.hostedemail.com: domain of herbert@gondor.apana.org.au designates 180.181.231.80 as permitted sender) smtp.mailfrom=herbert@gondor.apana.org.au
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gondor.apana.org.au; s=h01; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:cc:to:subject:message-id:date:
	from:content-type:reply-to; bh=uCfOU1H3Sb+u5HmQ3cpODRWHDmONLNVFKckc4P3s99w=; 
	b=FOhkTqDW7nwqCj8a06GyRHVgXZJtcmQ6qK/xyZU1ivrMAxH5j7K6R0yB6uv8hehzxultHu/bi9T
	7ILnn0JMR7NkG9Om8j5WekJkTl/SaUBKfB3s7pztOhB1j2Y+4CmU3lxEd4UsG+KfImVUlkKQip6yR
	DJlggr0e9JJ6HIFRcA+Sv0mnnUWzBh7jGuBeOqGTrO6cj06LuiDkfJ8WyVflnsOys7pcImETmHaoA
	/eU1o0s3pETzehDzVz3F/NWB7WSCiBXEXdMM6jBpu9VEhAgdwEbzvsEs6mOQYV9v/Tm+RrZx9yxVC
	gDBCmC2I7W7StO8ISaeD2T8eLOopdCkUaD4w==;
Received: from loth.rohan.me.apana.org.au ([192.168.167.2])
	by formenos.hmeau.com with smtp (Exim 4.98.2 #2 (Debian))
	id 1xYX6u-00000004ApC-3UuY;
	Wed, 02 Dec 2026 07:18:09 +0800
Received: by loth.rohan.me.apana.org.au (sSMTP sendmail emulation); Wed, 02 Dec 2026 07:18:08 +0800
Date: Wed, 2 Dec 2026 07:18:08 +0800
From: Herbert Xu <herbert@gondor.apana.org.au>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Uladzislau Rezki <urezki@gmail.com>, netdev@vger.kernel.org,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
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
Message-ID: <aw9VsId34_AQVJr4@gondor.apana.org.au>
References: <auqtTjXhD8is-y9f@gondor.apana.org.au>
 <CAHk-=wiE0KG+jkhmJWifXuAVivtB63WCWtdEpGAex7-T0SHd2g@mail.gmail.com>
 <aurAxRpCwzeyXeVj@gondor.apana.org.au>
 <CAHk-=wgPvbYRcKpQ8WTH-EYZRgMG0KSH+cZxY5-Hyf+X7JjWsw@mail.gmail.com>
 <aurJZ81qnbiHH_P1@gondor.apana.org.au>
 <ausS3LQNkdc6lBy3@milan>
 <auxDm_YO4oACA_d2@gondor.apana.org.au>
 <auzOjphJ8DWpXwUy@milan>
 <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
 <CAHk-=wi4cVNLGXR_UTQ534JqXEep_wvPv14oztj+6RDG=U_WLQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAHk-=wi4cVNLGXR_UTQ534JqXEep_wvPv14oztj+6RDG=U_WLQ@mail.gmail.com>
X-Stat-Signature: eairbjcmgfytu3opntkscrm7jnefsrwe
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 7C1431A000D
X-HE-Tag: 1796167104-194995
X-HE-Meta: U2FsdGVkX18byvlEpNBHYfbEXU+hhormJD2ORkMAFj5GIqOTKb4008GPlVweWtbKzMb+zBQX3gx4xzV1JR12WrE97Xyve6W0UiZEQgqJlWO2o/QJURW118jP/OPGcCVGrfA0G4BlbsFB2kYnDMc845xZqABUN4t2rgYG7ztRTuH2xg0AmG3EJtQV+H9474S+RYE0zSwm9SigNwJPTKGbtjFnW7XoGGh1vGSUvkqyCwyDltlMAUzx8gF9/rbmLFgBwq+BN2sQ+B/cuMmBREnRe68tYp9n2GsWVv6cOhS3vWQeC+2pVkctjfeJgIaNhWV3aEfhW7jtTxG7Ec+SZ19oFm13+ylG08B3G1zQFJysKGe6gXxiojbiZ5OcMWaBoS/k63TvdqSyW4MnBM59JRPYRYCBAQnN+eDaeo+4lBezgNCEnDheo80DgiuWMFYLgSNaHdXywd7IMGkx2CM6oWroy8Wfuh5ByvIUEMrDAdVguIQacy0t/EH4IpDal49CoweTicVM0pEY7tp+kbg+fvsPj79eS1Zilgaiuy6jlG2vBz182uFM0t6rIfblOXa2vGFPAaThZkXGAUq2T4bbpyp8NtfhMPhgdKx3FqZ01ObCjIm4csuKPWhDPTTG1iIyzomEmqUISDAui9tytHx2h65vWb3JfsLGMSYExHcPkHJcp9Lz92mJ//ZJtYhSCqY5yucTbt9Z3FmhyoJaPvUxItIUHnj+GdwRuSRMkH4Hmx2THsoz3upEYRqKBwVjW/sZzpdfhyg/U8hYmzM15vLDktfT7n43QvE3GBaJAYpxJ889EwEtYL2Uhzyl5HDL5WRNrYxd8uM/6XTZujLqvJleExbIu4JZ1cSUlpJjAbbb/LOM3X8GaJoimdwJHA954uxuQvESzG8NZs3YOXv/ZQfB+lWm859kNgHDcBnTgGUt6xqCPh30jxgLhH7OccLvJjJIYYQlJVhV4o9PdeuEvq90pj/
 /NibBlUy
 aN8WTWDDpQaXE8iQ7AtMRqTDJP4GDSHQvRD/RN0//6NYoFTiGQxTvXKXSmYabWuX7g7Yz1FRXiramYdc88Fyc2/xvMgzom+/SbQ6SBsL9rWDV/eVINh31p9cd0TkD2XKA8QLHVxEwHa115SqrraZlel0IMB9mHYgeQZM17joIL65/bphdzeyWsSLIJcbPIqmXZCV5i9hz5CKddwvt1denvf0pY7E9HISiKtEqzC9x1vXqugewXuYegLvN0mkoxmit4hExXPRwJ8ZFumoLQ8ULiK8k6Bh6gmEo5iVN9HMWV5Eg2wOQzp7qCGhja4YKJDQINfLxfV/HuuVNheqQBtORB2Gh0I6m8LQDgAvpC4IvKvTpOvlw3+d1szMp9qibOYe7ZxwODJhPVj4dIaPERANVTwNoVrnYw8dDRt8PDXw/FRkQkuml7f8lCCP6iP2XNjBvSK7xMAmZRGx2ux2NC5LZpCxvdk3I+lS59DdXobDYu3BmknXsSpVOoCjpr2ERi9hPNshX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 09:01:10AM -0800, Linus Torvalds wrote:
> 
> Bah. I don't love your previous patch, but it's better than this one.
> 
> So I applied the one to just not support kvmalloc in irq context.

Thanks Linus!

So just in case there is any confusion I am withdrawing this patch
to bpf UDP.

Thanks,
-- 
Email: Herbert Xu <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt

