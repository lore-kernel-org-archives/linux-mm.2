Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0DB93606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 08:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=QzNhcgsq
Received: by kanga.kvack.org (Postfix)
	id 1299B6B05BF; Mon, 14 Dec 2026 03:33:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0D8706B05C0; Mon, 14 Dec 2026 03:33:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F332B6B05C3; Mon, 14 Dec 2026 03:33:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CDE646B05BF
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:33:48 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D31331C2896
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:33:47 +0000 (UTC)
X-FDA: 85541925294.18.3BE78E9
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	by imf10.hostedemail.com (Postfix) with ESMTP id E2910C0010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 08:33:45 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=QzNhcgsq;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf10.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797237226;
	b=ZNl+JRUm8z4dzqqbSucPb4cR14bRUTH65NUERHij/+1/6iRb5Hj627KdUkyh4ByeofEoyX
	tMStLiL1Zvp9hrOQhH7Kblkljv2C2lIwucU0rJWFm0yl2Uf6Jh8A/nTi9NxdPvHTk55Wfd
	6rB3lx8oK/Pv2jXaWDxNWry2oAfh900=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797237226;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hwhIoVL66G2pcuz6DBo7Ls5MmT0TmMBg9SH0hzbNDbA=;
	b=asDKIevlV+E6L+WEFA4ciyAU23nljHk4ZGJEV8/hUWzDJsY27ZeDu4awPVA4tYqsyUeeYU
	MnmmoXD7Ul6onqa4FVR3hKivwelRCA7PqDDDrUMlrRF8ceQilLs9dThrO9sbCEOIJoRl4t
	LM0DC4Gk9B2OrOaCWbvkMw10efA+9LU=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=QzNhcgsq;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf10.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so25905955e9.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 00:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797237224; x=1797842024; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hwhIoVL66G2pcuz6DBo7Ls5MmT0TmMBg9SH0hzbNDbA=;
        b=QzNhcgsqwh/NH3GPbSDjg/ioLtULhFBG59wKAv6IlUh+zPKIawwJd0Jkr82OA73pkh
         0FxL1AsInNGrUF+pmVfeazpzc9F3+zVRy0xrcxp+wLPdV6h4Gue9R4CiBVxl4xTRBOHr
         HCkzvQqyiQQr2aQ+81cwBoenR0+bZTPTbD+CA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237224; x=1797842024;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hwhIoVL66G2pcuz6DBo7Ls5MmT0TmMBg9SH0hzbNDbA=;
        b=uRj37Y2DzhPmA+TFXnzHa+6kaCe/VxsKYBySFUJPMBqK10tOSad1pjAFuCTUuydJ7v
         8p7ecoXjW+wiq/ETQx/KaM7ESJj9bKf4Vs1OaxAduR50fUl5O47Q6MxIndHXjIau+Zt3
         83UYnnWZLzSKT1clAcFftn++i9s+obv9MWniEHJyh9/jumYQT2rQiJLsIwv53aqCKGem
         g/zZNsRso1dcnC36j1c8K607qs+9EH8GDTD4BLxrCnnZp9Was76T50vkLRziAnMp64Rf
         Nf+pdhHghx6NSv9FY9AiAKuj/tChjz6BeoAt+YMhQwKF7Qf9U6y8beHthEgpK8xOr3Jk
         cvZw==
X-Forwarded-Encrypted: i=1; AL+hErHZ3GWpQamd/Ny50VCaqqQA+qUbeoYwpHvi3UaBk9Xo2G82wHjvn7talZdYefoRRqJVuVZ2WywjJg==@kvack.org
X-Gm-Message-State: APuU4Z/7UQK48n6GjghaLqHl3KsmO0UxYr8aQ1avJ2V9Wm5uZXkva5IJ
	LS2uc1v3x/ZKw7xhgVuU4Zfb3VM5yuG5h9Ptud7kEKHGw8J4nHi5dduk/w9RV1Igy0w=
X-Gm-Gg: AZFdTZfHoZMatMX7Fl12rurYwsnV+q2APicq3BDZmhbrwaFRWcql7FHty/L+8PksAp4
	9uR8udE+hvy9wPBWOtzQ7sp/0f7c2KwIy02FRMVCxLa00fxL4oSm2+Cf3zCy0hyNjXoTJKNgWEB
	HI9C9cCEHBDTAAd/JEJYsfjcVwFBcuSAtnyJjsG72ILOTOYO35uc2bd8ygM5xbmrds2SOnBqmf1
	qAsvSjuZ43w9VXMW6bXCGkz0GiZSpoKKzBLo4pfa1weBHkGv+0HG2q+JA6hdrAS/59KAI4ZMMUc
	7OryWQwSt/+phDZiwN+rEweZCb7NxjIAvD7wiIOI2kfaz/3PYNApQgmOGmc+6LWvo9Z5Dlrhvlz
	3dnIhYJ/Wu3LGNsL5bWVIYfYAM0AZFlsibr7UaPzUK2H+vNGB+vDJw5/GasWorJW2MQUFIua9lQ
	VvkcPX1VuPbwPxRNWXZiNCghVfafrKz9Y+mtiBvxEpj54cwsinw92FP461IVUl8DQvWoRv5EvIu
	oKX6bhK1SXYfgoaiZeRgDU9ViZDzKOwf97juQjS6gQ64bcyUltFQyfzKv2Z+SqRjuUbLUnb/8zP
	vH6gcDbpqrP+3N6Qi9QKs6PKqw+HZ8juhY3xDYWCl6V74sr78+lY3Z98fYfwZCfSgJC3rcAKVsQ
	qNcJDw8AwgqUGYvhXkdhv9vD6+zFMFfmeF5JZlZ0lK5gCZklpoM19kEuTGUvaa6up+suH+e8+FC
	q0FOaFam0wJwvyER8ANuyI0VvEVs8ros0GBYMTfTyJir25ETLplV3kM2oe9uocjVX1sLaQfiwmV
	JPK
X-Received: by 2002:a05:600c:4686:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bd8248bc8fmr34261455e9.20.1797237224574;
        Mon, 14 Dec 2026 00:33:44 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd83021f3bsm59091285e9.1.2026.12.14.00.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:33:44 -0800 (PST)
Date: Mon, 14 Dec 2026 08:33:41 +0000
From: Chris Down <chris@chrisdown.name>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Peter Xu <peterx@redhat.com>,
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 0/2] userfaultfd: UFFDIO_MOVE fixes
In-Reply-To: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
References: <20261213-fixes-uffd-move-v1-0-41bf8de56e45@kernel.org>
Message-ID: <ax-p5Wfgkc-1DqrG@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: zfhkuz4y8o4g39egdg7wk4rrpk7n71b6
X-Rspamd-Queue-Id: E2910C0010
X-HE-Tag: 1797237225-542017
X-HE-Meta: U2FsdGVkX19oC/sIe73zXMHuIqsa9w/gzA4CgztRx1LQqViZEjVyiruzlteZXmG2i78oYHpMQB9nzG4yfPBYAzCr5SKN68zEv4PFIxYxrb4jgWASLNSANUBaP24+ELLSX2UyRELt2g1PlfFwFbkpSWogFKVfmbjjeAZMUJ/1Np6QQLxor3JBgI8TW0losqo5icFHnDO7+ZMFILnsmfUf20hUg9a0stE1b0HIFxt2BJUnpV+rdP+bNJEc1VXThLTZ/TSKvllgkxYEfYpCchCxFOcbJS6EDjGoJ+rqn0TDpkXWWFGAJzQQhlwUaX2Eaim2yh99HWjHbdrzCOixPQ6i0biPw6jJfHWX5HXxNWW7/89qwEcF+F/J3PHzwz14JLD/fdj87bhqxYlfAP9W7eV6gGsTu6F6vXeNB6vfpzRq+YUwG8kqUx0nEo5k8hsKvSFw5SyLY3IK/5OhYbGQZMQdy+XwoRnq/EdHt7AAoaGD6zxzoAv6zqH1nfuTR/vqeY/TPSjhWiQJr9ohpLqrDqLiO2z7gC9qyy/cdXSFLz+azZkVuh8nsFC0yJnDBUo7kj/qO+ZW5gs41dafbfIZe/EpMKg7R/trkzDWGmRgGv5INqDKwjkuR9cANjn1S8FA7R6bSohYx1MWOsc4BLl8nHJoT1kR8ScBEjm44m/1tku/XvVdDB7w7nTI3GsJdrXSqqSFqLmvBCzpfEKXBHNFGKHN6yemXqbfp3J119Kfz0TkZ/gjQysJtN77uzCZ8aQsctq4lkUlET02O11LeaFPDwS8UR8otnVJWe3gDRT4lchuKTdYEwLVph6K7CdCMKnu+EP0qbeqySq/CSqHYdGt3+tIwz6liUdcGssdenWmSWYX5SASCOMaCNbBWca0ZjK19wfIMhxULTaW5zY7Re8K17DqxTdTjiIOM5VvvmGkYjLTyHV2iJ4sajkjZIM2jR1qmuNkQjUpHtp21A5PpbZMjCp
 tF8yAAGx
 rte3b+dPgt8btle4e+E83FOf4YJ1/Eq+tp2jc9nsdfQDGYC7rPRcNXFnrHAPcq1DYY3CmYL/8F1dVkwfYuxapRgE7ws7rLWu8XMhhnP4A3+pjGOuTW6+r05RuK2lHyq5zw3pGb6dg5oRb9tQxMYKAoVWK2DZwQtPxBGG5N/guITDHoczjKUVj6De8AYUSGN36lGRv1QOojtoB4BWaU4MreolZQ0r2ZMIEZmjOUflI57r9RcqoDqid4euywlQ3r6PDvyaofl35OO06eEM8iRfFOSTHOW29C2wOFqmTl43Gacgt0OJEc0rw2T3sNSePA3rf8p6KlnO701LkAgkOAWLtYLF175aAdPJcg7GEK0UgIRU7/xZi9W06iNAfy1kwtRc0mPeYtDcZCzyNEqmG2twwkzSfA2itES9DoerI9Y1Nxoq1v5BN0Xrnbze7IPOTjh2UQNTR4rgNPVZ4hf/SHaDRgTzGZkNxJ2pVGoF+og8C5AW4hlPMlhPBzQQzqqIp9w7uX3O6ryN80+qIKE+gTILuuydrUmdac2YbW9Zfh34MJum2hKNMJoBuwsCsbql1YpmBwiTPt5W4WP8md3rb0DJE681WnXaXcli2JS/KQ1tBLO+9Gn4AxCETjMkKS5UZxwRpgtsD5xwje8nhQz9TFRx1B2sqATWLx+iQIFPQBFZ+WE+szdS/OxyHDPEKMPvWNE6+sw/WpKiImqQ8vmBEagOg1OTCdygaYw/KhVZviTO6dQz7GmAtc7/A+1etH0Tvh84MkFIt46nmF/Az4d+r1OOcio+F3g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike,

Thanks, I've reproduced both of these on x86_64 and verified that this
fixes it.

For the series feel free to add:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Chris

