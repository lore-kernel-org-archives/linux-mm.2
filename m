Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85317606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsMv0P03
Received: by kanga.kvack.org (Postfix)
	id 9756F6B0627; Tue,  1 Dec 2026 12:27:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9272A6B0680; Tue,  1 Dec 2026 12:27:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 83C0B6B0631; Tue,  1 Dec 2026 12:27:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 62EDC6B060D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:27:12 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C2D0A1C4A83
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:27:11 +0000 (UTC)
X-FDA: 85496095062.25.AC9A89F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 3439E4000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:27:10 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IsMv0P03;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796146030;
	b=Yb3V3+V4p8foOQcuzF58OukxGg65uVTQZjvyv9KEPGLRGxmjxBb5uQFwPUIfWrA9VdcZa9
	hLPg9vRP3lU1G5JERY85bSKM4WFk0JLIJlHYpsVgJ4c2ON8nXvAN8e/LusD8hcWyBOKy/p
	ixM7XAlr0jNgDFSS2WZI7vhIEStbGgw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796146030;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A8VRMQk6UCvKKapgiCJyZyY4Tf/JsVZ4TMo9p+1NSH4=;
	b=PEgiCQAe2riK8Aad9Ly1nHSKQJmjz7UxUzl+Efz+1FcrdcWsEuwMuuV3XoiRLEqZF+3iDi
	wJaWgOIoysCO1ZDBg/baAdWah7AjSZqE/TDv/TthVmyc2dJQ+xpuUqhlPQcmZ6CkxPAer9
	R3IN1Bf+IGdfY2fzT+h2mlTQnAUHR84=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IsMv0P03;
	spf=pass (imf04.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A7FF161EFF;
	Tue,  1 Dec 2026 17:27:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C32391F00897;
	Tue,  1 Dec 2026 17:27:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796146029;
	bh=A8VRMQk6UCvKKapgiCJyZyY4Tf/JsVZ4TMo9p+1NSH4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IsMv0P03jTCofR5vYxpHV7tWWGeekCSSM5thmHH04xj7RcA9VRuNUcBfwep7eZWm2
	 mPK3Ou0mlU54cvBi7A8S3oJsGXY5uTxF39FA/dEZCa0jG/f+JwrydqL573OiBxuGMW
	 g/9zEY75g/nxoAXVj2tdv/N5ED71Gm6e94gFPEOfTx2syEByYOkcYkNWPMOY6ZK6YZ
	 7rS+L5CW6pUKtZaKVNgUsrORkzJbZi6Br4+CmO8KiZCnZf0QWTZQanm1CSUBFtpDOV
	 6lY885NjZQ7bNhvIgjpSgo4LKIQv7dGEloW3r63RdVlmlKj5LOTNRFTthoBeOK8IMu
	 Ao9miV+hfjMiA==
Message-ID: <sashiko-outbox-243843@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] mm/page_alloc: do not accept memory proactively
 before watermarks are set
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pankaj Gupta" <pankaj.gupta@amd.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>
Cc: "Suren Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Zi Yan" <ziy@nvidia.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Tom Lendacky" <thomas.lendacky@amd.com>, "Farrah
 Chen" <farrah.chen@intel.com>, linux-mm@kvack.org, pankaj.gupta.linux@gmail.com
In-Reply-To: <20261130172641.237214-3-pankaj.gupta@amd.com>
References: <20261130172641.237214-1-pankaj.gupta@amd.com>
 <20261130172641.237214-3-pankaj.gupta@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 17:27:08 +0000
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 3439E4000F
X-Stat-Signature: n5okbrrgopguy55riz37wuiz31sqsgah
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796146030-78663
X-HE-Meta: U2FsdGVkX19a2oAUBVLYwQYfkS9hAuEcXvWGPNs4fO1T4cdybSw32isO3R1mTHZ8W+hfFkyiWgYtzl8mZnMHgnwX6v48nmZPMsqz509OI6uPSJv2l8ofVgZj632/xm3c2YBdPilgf4sC7EnqJGVqCxlyLD3WCUTQR6BU1G8hjsncXzZzRptnc5XxPwDro7ks1A0xDcIp3I0xVHg+d6myWKY0wP2Ub59DTjADdbgL7MYVPybN0lCuwO4r52MetjhvjO2WDwQ4DC31VWQ55oi1LcL50nfp77S4B6ymSTYFmLvbqxtaY5prUrhrD3pMVo9Mn+KLppdSb+qqs06BoSVAkIk06HtQ/b62xDN1h6VYMbvo619efAeRYIqJZ/jVRNf7viAtiSr5Ov3nrRHg6xXvM3Pv1iP3u2xPZbA4h0a9eFsUKb8nO9SLJ6py1Jiezfn5zLxM/95efM83j5p0wLIc5sJSvymaZOYBZT0K15PplE649e3eW5lVnEjbHStibvTyW6JAYc/1zwab4C/+QyuG37cbA44/k/fndm3XIMhHjkLNCn/i0tKF0/jCIaxHt51tbsEEvYwKEk1CTsNGID08uxFRmDAQV9aL7BbeOZbfQHBR10NCtHmlWNd0dIz9LqU7MVuK+ZPJBtjglPxaMmx05oXryCFak1LIy2K0OO0bHgFbsjQvCeEIcGwuA27jZZ+g/unfrDJBPdcazaOiHCXk1X4aI+4MRCU0teGXGUyAlKncPTYwRLd39+FOnpeEpRdtN5Nf+JM7tYY6Q9l//71K83Ijtx0gr4bV07W+vSq0ii4lv7WA2dxAxnWtokPV0EPT7SRLkeTm/Ht+L7cWjo5svJy+p1cwYWBUIagdZFZBJp+uIAk4b1a7hT0Azk/fghm/kWjkAuSdAHmQ0xhJzTu6q5ZFJVLXLWLnFs1hj053WSRYDn48avgSEE+g11rtZ3uW9D0QcUgMy41jGXTG4HV
 COPXCYOD
 nM1ably+qRUsXqZs2MGsC3JiQoCfm0xvQaQBV3KE0S0cBkQZC8pThUpfUN6jfnWtdgj+8qNQYiH3m4c7QpH5Ys1ubhi8V9yY48Gt/ESLiU/8yN8cpaZzitEBlwt76MXLfaWZ59ucI9vHAnoco0KNemQrDKPTi3MqPpKhtfebXUbhYeu3tROAOyVF80gssVcpFRxMH4FE6a2ZH75KgS25SusnxL8FNXfLhDkX49blaSqEEhjqLnZXYGJzX5Q8BTPCiwtZsuMT6tq6/a37PjdVBUo664bo4Pr1LTmsY67GRq5izjsyVDpEeNk8r5+ldIrDYQKBNVpKWVAs4+emkay/UtnxSk53yfEphlZq0RViUKREpxXIZwfn07/ivqcQJkbtiPWRgCpkkYDn0MCUG9SkZXUCwnLGFw8y6gCxlxD1/jUlMNZ0RUACmnYRE+F74rIHRS/vELNZtvpwklYsgdFepIaf2DOL26m4ijTB0m6cmUFyPf+R2xDkQCoOupabVdlY0LzfFWy1p/J72E0XSc6NlVaZUpkFrQ5t037AF19z2V9BBibydd+ZRRlvtTwK78RSnQlS6om6MPAdI3yFcrAKXKuiLx8mYaUBmhYhNhfcHlVtq5tQwoz6li2gWMIvGjOIoivuBx69iEJcdlzKP9xOACwB7PZNHB/PvUBWd68xeJmk5oEMOS0m8qwPN2txd1wMEoJ4JYNpvzHVChl3dRKh1Njk593UVVdlvBMQvwU84JgTdIT0cyOeqlfMrLS+uvK2ThFtc37NG+gsi2pX2yQP18pWz78DLV61YuzOPIU9YrifrwNjYLzcJdOzQ7QhspK5W8uDqRbiigq6hVP9NLBjONM7HrWn/dcXLsSnqwDEkoEEFVMf7zATCJDpPPxggx3pgqzkLdENzBNC0ynn+u01hj1XRW3GCvz3jDTCyo99tcuwpD6F7FFipc+cgHA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/page_alloc: broken unaccepted memory fallback in
  alloc_pages_bulk_noprof()
--

commit 5ff45011bdd58457e1cacc254e4e75587e5fd4af
Author: Pankaj Gupta <pankaj.gupta@amd.com>

mm/page_alloc: do not accept memory proactively before watermarks are set

This commit makes accept_memory_to_wmark() return false while zone
watermarks are 0 and introduces accept_memory_for_alloc() to accept one
MAX_PAGE_ORDER page on watermark or allocation failure during early boot.

> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index adba323ba8942..0ca638c0da462 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
[ ... ]
> @@ -5295,7 +5297,7 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, in=
t preferred_nid,
>  			break;
>  		}
> =20
> -		if (accept_memory_to_wmark(zone, 0, alloc_flags))
> +		if (accept_memory_for_alloc(zone, 0, alloc_flags))
>  			goto retry_this_zone;
> =20
>  		/* Try again if zone has deferred pages */

[Severity: Medium]
Does moving the early-boot acceptance fallback to
accept_memory_for_alloc() work in alloc_pages_bulk_noprof() before zone
watermarks are initialized?

Unaccepted pages are already counted in NR_FREE_PAGES by
__free_unaccepted() and are not subtracted by
__zone_watermark_unusable_free():

mm/page_alloc.c:zone_watermark_fast() {
	free_pages =3D zone_page_state(z, NR_FREE_PAGES);
	...
	if (!order) {
		long usable_free;
		long reserved;

		usable_free =3D free_pages;
		reserved =3D __zone_watermark_unusable_free(z, 0, alloc_flags);

		/* reserved may over estimate high-atomic reserves. */
		usable_free -=3D min(usable_free, reserved);
		if (usable_free > mark + z->lowmem_reserve[highest_zoneidx])
			return true;
	}
	...
}

While promo_wmark_pages(zone) is 0, accept_memory_to_wmark() now does
nothing.  If the zone's accepted free pages are exhausted while
NR_UNACCEPTED still exceeds mark + lowmem_reserve, zone_watermark_fast()
for order 0 passes and breaks out of the loop before reaching
accept_memory_for_alloc().  Because the __rmqueue_pcplist() loop below has
no accept_memory_for_alloc() fallback, alloc_pages_bulk_noprof() either
returns a partial bulk allocation or falls back to single-page allocation
at failed:.

Conversely, if zone_watermark_fast() fails (because total NR_FREE_PAGES
including NR_UNACCEPTED is below mark + lowmem_reserve),
try_to_accept_memory_one() in accept_memory_for_alloc() does not increase
NR_FREE_PAGES, so jumping to retry_this_zone loops and accepts every
unaccepted page in the zone without making zone_watermark_fast() pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130172641.2372=
14-1-pankaj.gupta@amd.com?part=3D2

