Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B893A606A6B1
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 08:47:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIGzXEu9
Received: by kanga.kvack.org (Postfix)
	id DB8AF6B05D8; Wed,  2 Dec 2026 03:47:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D69466B05DF; Wed,  2 Dec 2026 03:47:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA7276B0619; Wed,  2 Dec 2026 03:47:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id AAC4A6B05D8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:47:13 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 4A14FA0227
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:47:13 +0000 (UTC)
X-FDA: 85498413546.24.19584D5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id A8B5240006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:47:11 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AIGzXEu9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796201231;
	b=fC4K/kCV0VOZPqvWum4gsKcixHlE9/SQ3ktp42pzqkkWbt7uJ0nKD3I9JxbVKaX7mOmOkp
	1pjud1N2K3sfxZHxPEVxwEnDGi4E226YCmLe5ukeLsfSOib0FxCtBcWMRGZfOR9yfO4ENk
	y1GzSnGfYHvROcI6UyqTVkrqu19cp18=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796201231;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=avR2rJ/bR9/YXe3hCNiXDDixQMOEO4SR/eaFDUyKjvs=;
	b=mu0FQyI/+NxA+Du4SfcsQrEYpkZ5YtKCC4lZhn7B1HUTF3VLE+PFP2oz3NprRVEQRmMoKM
	H7R/nB0IyQVfcXkJHPiuenp1gcb1Dxx9G/5xMi3X1LcuERgNl8M03Zph6zpo52wAQNvb0t
	xC/ncsNI1IpUKpSub0lX+J9WDIAm2r4=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AIGzXEu9;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 48FED62683;
	Wed,  2 Dec 2026 08:47:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 236351F0089C;
	Wed,  2 Dec 2026 08:47:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201230;
	bh=avR2rJ/bR9/YXe3hCNiXDDixQMOEO4SR/eaFDUyKjvs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AIGzXEu9awc+wC8kel5x9d3nqmEJsgHO3i0zQCzirJyjRvGvqtD9tP+5c8q7aOvpf
	 bQu3dkgi62lqhUrRjS+QSBDzb025XvGA203d0GTXB3QVLkpORtQnah3bjrxGDvOH9H
	 FgPhBAOtS0ptSENdLbwqgpehSUXe1mOHy5bdk8VdrGVTGJOSRwlM2U5el99yFyBuJr
	 gYps5pbszs/m3RfaQUT5ykw7EArE263Co10+eXrgJGc2CyC96uWceZskqs018Coi1e
	 3z7Va6SFcsVAfrF0BQnLFspEbieyl4lsWDa5k890ExSPHuJ/MmKzo4WlD5CGp20gTA
	 k5QIkmJqQu+mg==
Date: Wed, 2 Dec 2026 10:47:04 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Amir Hosseini <me@amir.fyi>
Cc: akpm@linux-foundation.org, edumazet@kernel.org, davem@davemloft.net,
	brauner@kernel.org, muchun.song@linux.dev, linux-mm@kvack.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH] mm/mm_init: don't shrink large system hash tables below
 low_limit
Message-ID: <aw_bCJZhudF59_HQ@kernel.org>
References: <aw7fxwCeHX5jFYW1@kernel.org>
 <20261201182438.2672909-1-me@amir.fyi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201182438.2672909-1-me@amir.fyi>
X-Stat-Signature: 8htxodg8rrysuqkw9xpnjydfuk5p1jna
X-Rspam-User:
X-Rspamd-Queue-Id: A8B5240006
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796201231-528667
X-HE-Meta: U2FsdGVkX1/wLFW8O9aYt39236BJk+GjkJkPT3BykCAaEXXdUutp4y0O6y9jcVfB6RnkJmYixQRb+/cGCpWeFj5PpW9QHWDHFw/Zzgfp+yBNHNOArgPHU+PKk9oXJi39Zisoi1mdxN2Rhnba38UNDLe3CorUr/BfmsORaJiFPlhKUulwHRpsIsKrHM4iyYU4qNiV9Q9GUGKTEiSmPD7OhAmD1YnMAW8snIIJqkYUlBgOtNT3I8hohQmyduhNJ+0EFsNCmrn9Lp7GJdWPS0p3Pv/AEfebHJ37n3rJdTehougbPue01Ysp8mp68bLj1h1dsDbkj1ZF0ZforRfiZ3CXVZeD1b4amYADhfvWR6JkndH3UG1tcTvQyB6axgt7USoRyC6eNqLChqgBQrgO7BdNQz9FBBsQ9YfkeVwAcoPc08RDcPn1geMm0Fi6xKL2fXv2JK3gxt49/YPhaKTzOgkNv8M/vvXe0gxDgiowGtiDhF5AG996Fe0sQ182ASTK8+RL1uCG0zG1W7oCNGH8i7WEcDgejUaxw1VzOd9q2QMmieuPeZ939Sq/lhU6686f7soYsy7wCD+f9BL1dfashrK+MMD/N0H/bQ9Ny+lWw6wJzzcC60rs3CxLrg+Mvs0OeLixwo1aYcIOSbyh67T2TKh1RASUbIVIjg/u02+fQqE9H+pwx+R7CZG7hytdedU3kaXAY05Lzm6q/iRe4+GL/8sc+ToIAdDFXWl5BPxXrARIzKLlz7RblOvmBS9YO91S+J35IuUiFcx9OIvkA/88/alOu17XLa06cIDrGlYw3QrIOVlhPN+PrzdGe5gHeoEYeXkbUdmSW+Hq7QpidkabrNuLR/hFkObPVdDBvCCwVVUUrDVHDEZPK/DycYFhcYBpRXpJyFCjrTYh3dEteayDadzByKchxcrUNAXkge9uo2vWSze2I92iln7AmkPzpf4nCpciQwlQJIklkMDLw+Y7cTi
 Q6omQZhs
 a79KEy7vItTICyqR97SdlezQWILjYz2DcK4v6xe6apkj0R3pbbPhto/2b4AMqlJT4ZyGpFDhkZtSrl9bAp28RaSMFzOQHbJPDB8YVljeEL1Dy68kzxafRdz408XLcpMS8/rqUBpfMa5H7X8tPNZrf+XCiXxVpg3haSsL/5WvneureLU6ExPypevpUYX242Yru3nKJM2XKdIbOU6yApXtei9d2xRRCZOXQZybzqPEjfk92lTv1ZfpyxyTJcMMaFRlW/C7zcRtzGthSsqlnqsd8IBI1/N7cnPCDZ8RQu4tsqaFqX9yi2yByJKxTWU2N5NgI4BOw99OGsMPcUaPcypA5UzG5riQXgyggXAAXXBczilvv7O6SO05zKM8/zZcCvp3ZsE5YXcB23534ZL86t+pJtM4381nT/HSGsQHUCWrrYuwi/N/CrmpjeA20XiCaJHJt1edqzYxVxsaxwzVG8KoEfbHeFFAPjCyHFw6i1M4BL5ld7ZwIfJS+h5oZ7HJCxiCxv++PQ+KJa/Jfg/1gSZSqmZ9ANg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 06:24:38PM +0000, Amir Hosseini wrote:
> On Tue, Dec 01, 2026 at 04:55:03PM +0200, Mike Rapoport wrote:
> > Since that table is allocated in an initcall why not simply replace it with
> > kvmalloc_array()?
> 
> Good idea, that's much simpler. I tested it with the same fail_page_alloc
> setup and the crash is gone. I'll send a patch.
> 
> > You are right that the loop should respect the low_limit, but the entire
> > alloc_large_system_hash() is quite convoluted and I believe it requires
> > more drastic refactoring.
> 
> TCP is where I hit this, but UDP depends on low_limit too.
> udp_lib_get_port() keeps a bitmap on the stack that assumes at least 128
> slots, so if the table shrinks to 64 it writes past the end. KASAN catches
> it on a bind to port 0. This is very unlikely in practice. I can send a
> small patch that just stops the loop at low_limit, unless you prefer to
> fold it into your cleanup.

Yes, please.
A small patch can be backported, a larger cleanup can't :)
 
> Thanks,
> Amir

-- 
Sincerely yours,
Mike.

