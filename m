Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B84C8606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oaTKC2Iz
Received: by kanga.kvack.org (Postfix)
	id C09036B05B0; Wed,  9 Dec 2026 13:27:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BB98F6B05B1; Wed,  9 Dec 2026 13:27:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AA8636B05B2; Wed,  9 Dec 2026 13:27:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 80D196B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:27:06 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 195B8A7FF5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:27:06 +0000 (UTC)
X-FDA: 85525276452.09.4970692
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	by imf11.hostedemail.com (Postfix) with ESMTP id 2669040011
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:27:03 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oaTKC2Iz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.224.46 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796840824;
	b=Shi8zr+3nf21ODWAy8ITKVc6N0P6yj+VDypJNeuO22AvYCFFzkfNaxwZEg0LaSxoSLO+a+
	07f/gVw0zTxOSbUR8uSrQ5iGgYFeQdyTX1CwclomYkoQSJ1hNFLegFvyOLZebUSDo6i/xq
	lV2zb0vjqd09cuWpLjv5WZvm3KibC+k=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796840824;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=43F+BWePpe5G4mJhIqHSuCgZLXO2bK4PR5P4sEO8M4M=;
	b=ZsjtXGpnXQKWk31/wmgpJ+CgVNN8yshDHdvx9nucz7RP0EJAjKxm88oJqOgySPcGOdlqcI
	gLawQUoa1gwr0bBRZqbp81h2qBFQdwffTY1ErBSIyXjGOuibqYhJ8Rzgeb+QrQa4DjEIGu
	jNkCyOEJ+vbx6kuCoh0t5yQXlStasxI=
ARC-Authentication-Results: i=2;
	imf11.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=oaTKC2Iz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf11.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.224.46 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67c58f18765so854445d50.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 10:27:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796840823; cv=none;
        d=google.com; s=arc-20260327;
        b=n3nh9tM17DRzudAh5hGtJ3l875wkc5Ha9c3RwlFaCaDdZc3AS6NE+y1aWjt+YqpTrJ
         NseyNVbZCESzfoUp4RRkVmYDVl5bUGx0OFO0YXaNc6QQP6BbM3GjpRKzRxSy/SR7pnUg
         IVSkcOZJYen+jIMMUlFqcOwudj+BWUKnMbimpWgfKprq7mBHC+IpR0Z4+3ZQeFUuuceS
         Ewpuv1zms4jDHhWlcZ9CzexDwGCA2Z6KCRuvgs+1RqQ5D0mNeHzo5LXzdhbECl7Iz/qX
         UqWXwle2sq0EkiQHHKpANYIRKVErN3RJYrWw5ZmKt9aR1pDMgQ8OoVCeGNoSHpLVxMLK
         Kygg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=43F+BWePpe5G4mJhIqHSuCgZLXO2bK4PR5P4sEO8M4M=;
        fh=GTzlqOCCV+cxGq382+Y9Q0h27A5/E4C8JSAYZ83w6pU=;
        b=AwplrN2j6aSzcVrrrdxKC/Kjtwi/J9e47DaLL0yuSARR9bVjYDI9GD0n4YRFOJpTOu
         IAbaTRERhriUMonykwpO7J+wP7a5OVh3rH8fdCQOz5K0uO+aVWR0JOXctKGhHXZt3HIi
         JiW7wYVLt7xXvaJG7r35m8orWXWQB9x/5m74zt/vf54kdfH+9HetnVFmU2gbWfzPENm4
         AxTEhHXnQSGrR1WhjC+1TqfPCSHGHiW/B6fFWQ4pdF8uAzN4tpAonMF7Kp0VA0HXPHuV
         LdWM0hQOjySjSSlQNdgRlvzRFzlmUcO4i/fuXygtiv4BjDgIiP58BGnmcMyIKnsrhCzi
         nnYw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840823; x=1797445623; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=43F+BWePpe5G4mJhIqHSuCgZLXO2bK4PR5P4sEO8M4M=;
        b=oaTKC2IztnAG3eCITEnqxq9rtv9nAQ0bNIInmWlIFJKlO/9ayXOmyHkgsbahbIt1a6
         CSM8hdwnW+cOwtHSPFAD3aXoEKo9RMqnZPFjqa18CmZnBXx/vQQ2gQz75q09p6kXea44
         v7t4RKT9GfSA3OGxIPrRYPH0xQs0FQowrIe8jNI4GzrdF3BBkONr6BQq0Yg6cjX+GQfK
         qj3Gy7Qm+t6HxOeeiLYyYZLPAMdJfGvUdD9F0o4EWS35LToCEoICM9Ym60Lo8Pdzqb22
         gYSPDguH+cV1JJeALPihdcipcSrYGQTXrcCboz9sfR1o/3+VN1ytFlIj9k6uE8IqJIF4
         KJ8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840823; x=1797445623;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=43F+BWePpe5G4mJhIqHSuCgZLXO2bK4PR5P4sEO8M4M=;
        b=qM1MqKF++yLuKYqqYHhH5MGb5rAJmYfKrSs3G5aXx7LL0u5E4XPZUGKZi+KKbl+wF8
         e4GjRbYbaFOwdcOcGQXZJsSiJ5bhe/J93x6Qxc1zjMnneZtVntynUwt/FGeaEE0c5y3L
         q69X4Qeiuv1EjQf4PWpwO2h/xCg9zSHwWLYEw4J+fKNh+Ah2jETYY74VKfFZpB4uNY+q
         guvwftm/2PjoPrIJH7Ni1XrMDMu3cA+dqKLTLoTdsGQnEh6appfuptPrPwVT97vyLLxg
         3P10tPqla96w8C8IHiXw/G/mV9nL/HSaMhB77s19gZpL4/a5ba58/4nnks2uAdVdEiCt
         +r1g==
X-Forwarded-Encrypted: i=1; AL+hErFMwdC2QmXycN0ZB3nnTIOuPMbDmPRpygohlIXfX7sMWoJ0TiY1VsniexvdJCWnl4OR1l2uvRw15Q==@kvack.org
X-Gm-Message-State: APuU4Z88J7e6zni2DyI34S1nBO0MDpjWYgPnwajDoobOz5YDt0xoRnn5
	fWnjF96dJu8zE0bR+WyTAxhrhH8s+Cn9RbaeLSGibQcUU8gptC8HRuJWtKlQBfrEd+HEOf/qtXL
	Xh6QQjFw7DrBQG/gNh0rp+BkMYcWSVOA=
X-Gm-Gg: AZFdTZea3v5ojBur8rjAuXLQ6IK9S5ei6+ioJSy8j80D/4CmEjwpr+ggwAaCSVInceH
	hU9zg1OrxcXMkyLBjSy9wqK/rP/sqEcI3JUR1eKzEHBzspiqd4ASpLW4TF4YpbsPvtcUkhgTBFl
	XPaThQjA43gERH9fEHf2dZD0KYCyntiVVVKq2hjy6gwPyVESiyigqJZzyjslX25BxsUD2IUfFku
	FqV3VRK74+9yK3udfVIMvHS8OVFiV+t8VjCCg9CYB1sElhar+uUaaWDfGgcaf9Fmpcy8HrUY7yO
	cF2yv+MEgunSJKxdmWsmoJ55TYmNtI2Xzi/7qLUJ2DQ/EIgldb0UvhjZKz6/4LnOvyT8wtBCC8/
	lQkNiblgLgjJ6VbdYS7WGs7FrJwsPFY0InpjwY3z/vt0ypJydXFdsH6x5jnW8x9gNWKLgg07vXm
	a2iyO38Fx4ztU=
X-Received: by 2002:a05:690e:1c1a:b0:67d:e7da:4e3 with SMTP id
 956f58d0204a3-6802da58a76mr1395216d50.25.1796840823235; Wed, 09 Dec 2026
 10:27:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
 <20261209-slub-calculate-sizes-dead-return-v2-4-cb6b2be5e5db@gmail.com> <58fc373a-a6e2-47ac-ad10-3249d86593df@gmail.com>
In-Reply-To: <58fc373a-a6e2-47ac-ad10-3249d86593df@gmail.com>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Thu, 10 Dec 2026 03:26:52 +0900
X-Gm-Features: Aa3M54pPrsfjmGInF5VXv9TKq2GGKUQ2MHHDMKII9pK3O9B9oxyecDLtUOoBMf4
Message-ID: <CABFDxMHdQYUq_pmC8QBSiGaRRoxTcW-By80mU7q-SpnQjzWAwQ@mail.gmail.com>
Subject: Re: [PATCH RESEND v2 4/4] lib/tests/slub_kunit: add a test case for kvrealloc()
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, 
	David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: g3e5zymfbkchdfsnmn8gmzfiakia8of9
X-Rspamd-Queue-Id: 2669040011
X-HE-Tag: 1796840823-776569
X-HE-Meta: U2FsdGVkX1+mku4w+JziIUT1fGctKqpJLWFwxV2W2Z83zDacWIEsLubd66t6Kq3agwSBkPzzyM+qVOTl3lWAW6vyNMi5xo5RmpW5laX8+GR5gow+jjj05uUrBb9tNygZaN7UhWSOHTrkf3EJ5D9TYrY3CcUJ3ptFwJIIW8JjiXs/V58FPRIRipSwsqYdIonDZBneQYfdUac+Vz5QGzFN4zaiuSGjKVGdx9jN+ViuhR/118WrmTOJ4xN8Bjs/0H9Ld3j70MLzu1HRAEtXIGvg2OHd7X6K06zZVqBG2yyrtJO49WEVwIRcxFp5LPYANOJ5YvS4MWJ3g63IRxr6PTFdKScqyXEYwGR5GrMoVoeCKTMiBWf2jnQPelPy+z4CI5O9LkNyTpei2EAUSIwlUhvbRSJojsJM9W/bpQLfeyB6RLQjFydfnsCt5d4buL81AOl8iiOGq61PKxk4pB+gSVTh6KSKUBbf/H5iHlsk+QEt/5U4+PyE/ecLTKZY2zQ5LgKGuPvn0fDlaBbB6x29lsESKL4tB3XTxKM+aayepIKa3aguXbdIWsIAxsqI1norSYolAAh5FVv/rf96Wn9jkUg7+X8DVPjeSgx4HhVXMOgobYr4VMBw6Da0ISrlK+G1xJKO4G5T+Ef4/c7yEkshZ29xm9xaM0j8cJ4t+Bjedsw0EWFbrOn0qvRUcJz+P33OWrkrzTh2DsZhgb4EkbavcsPfrb/NFbebyX8IfGy8zmiwXvASv3qKpf/TfVGguwc9luw+oXuZyQHqdsKqOMzLIRCTLqDGNxQj8bD7faGf85omJNlSnsk3oYHviZRgYmb4nRh6dsixrIt0erLYti3En3oilgLZ341V+aEtv5B9Mow0/bdH9zi+IrYvCc8z8fQHqqId/pEJk5hJE6JAchzBv6d2CYFGBP7tMfdwplWhypTOzNLchQkzUHmUvHHWYuNeV8FLFJ70+VXkKhEQTyU5dqm
 UoR6GzUk
 HWZIxLzchIX7LUo9l14/z0xglSsmzS16hB6q9Q4J9Ic6OHmx+5QCCDWklzBsZzcAW8nG6Z2IRgDRdaQrVxAfFzY7Sq91XQ5h+HrM/Qg+FPaly+Y9iPKt79Uum24gL6tY2EiApYRBkDy4R2PJFeEiMwHdPvzZMq3MyEpB1tBZii7hiR5B/eM3AoG/7MuAJOa9+sRHxnZLQEty9mW3yGxD1VJrcHj6R3SRyvVuh84XPJ4g0AzgoFo04iVomx7HyasQu9vH//ixFhKLoF8ldaWHhrtrAKA+HurLhIUNRXaAS19HBL6fTzioVRfCYD3k+Y5jFPQ7bpa4Me9BX316JfA0/wNe/MDDlN01UjmniCCQLZgT28Ojmjd+zY0g75bhAievEwkvhPljsadIF9pURPclTDmv/eMB6ymB3xiyiwQt1spwGZPG+SSqJdeDE4fiMKH8HlPQs9rol2VtftGJjh7peFYjttYoFOvS1CvMF7fQAmRCOGTXyHFHI56vCSJactzl/ssrVGtK17wn2YnlPrkpdXcmLDGsyfhooaB4RIjwipwtDv2JmC9rruz3Rq+9kXdUHxjnM6wVhHBvLPBZgG4oHybTswoXpuR7A7afvBwFyjpJKFGipmAqf1oLmwiz/401L1BAiPe2c8SiLq2N37HOOufaq6tHc/3ZxzM3OdafQ+mYd1WWNBEmvmNZ1pLPU8w72IsbFhleRZT9ax+FZfIbgpyD9jA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

2026=EB=85=84 12=EC=9B=94 9=EC=9D=BC (=EC=88=98) =EC=98=A4=ED=9B=84 5:58, J=
ose A. Perez de Azpillaga <azpijr@gmail.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=
=84=B1:
>
> On 12/8/26 5:58 PM, Sang-Heon Jeon wrote:
> > Add a test case that kvrealloc() zeroes the bytes beyond the requested
> > size when it falls back to kvmalloc() with __GFP_ZERO.
> >
> > Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
>
> nit bellow but either way:
>
> Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
>
> [snip]
>
> > +     p =3D kvrealloc(p, KMALLOC_MAX_SIZE + 1, GFP_KERNEL | __GFP_ZERO)=
;
> > +     for (i =3D 48; i < 64; i++)
> > +             KUNIT_EXPECT_EQ(test, p[i], 0);
>
> nit: maybe a KUNIT_ASSERT_NOT_NULL() before the loop?

No problem. That should silence sashiko as well.

Thanks for reviewing.

> --
> cheers,
> jose a. p-a

Best regards,
Sang-Heon Jeon.

