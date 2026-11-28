Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DFE44606A321
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 18:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UXUd81fA
Received: by kanga.kvack.org (Postfix)
	id CC3636B05BD; Sat, 28 Nov 2026 13:27:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C9ADD6B05BE; Sat, 28 Nov 2026 13:27:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B88ED6B05BF; Sat, 28 Nov 2026 13:27:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 950826B05BD
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 13:27:53 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1059A140716
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:53 +0000 (UTC)
X-FDA: 85485361626.29.4F89E36
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	by imf05.hostedemail.com (Postfix) with ESMTP id 34BA510000A
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 18:27:51 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=UXUd81fA;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf05.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.178 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795890471;
	b=kFUc+u2n1GYfVTTbODK2/miyAn3wKhNnWx2RtkkeLWNMYb01cGBidoQr59XuYL+R5nsrwG
	hrEPZuZrs7y8x7D4O/4KO1VmE6+z+LjtNR1HJoSD8Z1f1k6SdBj4mrXOjsM9rJixJZvJjC
	Ajdb/UsFX5mwv5cYKXU9Be2ImrInwdo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795890471;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=B1BpSfpKomnAWXnneMgOIOUIIupPUlkHnrdwJoMfDG8=;
	b=ldoDnkPkpZEoQ18mI+UDf2g3zNpJRt/yrxmBCvDKRM/YY5Clk9GP+1U8j9ibETsXxj/xKz
	Nj0Vq+JDMgXy2qCPrBx/wFoJ7SYPUYy7IJOuAAyF/zaFxFhzqgnLWlT41OhQJekn7prpuF
	2txp4xUIt/5SCl1+cyqNOTP3/KKIYzQ=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=UXUd81fA;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf05.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.178 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4c685c751so79893697b3.1
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 10:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890470; x=1796495270; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B1BpSfpKomnAWXnneMgOIOUIIupPUlkHnrdwJoMfDG8=;
        b=UXUd81fAk2i4WGfP5PG6wEk/ngD91O6hfzema8ftkqhEiI5RGyqqan2PA2L5w5DXrf
         6cqPLgY4LYiKAgkyrtKPRgLnb9IJKQ+/mQbvzvyb/6ad4djRDb2axz5j0xVuYHUQfLap
         gnhHQjgvIVwtQ4XDgucUPFJaEIWgAgis2/T+M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890470; x=1796495270;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B1BpSfpKomnAWXnneMgOIOUIIupPUlkHnrdwJoMfDG8=;
        b=PWGb0EfojDXjwbFQau52TuaomanliMuuCOcxPSI5vvZqopcx9uSnrJJnb8lT+35nL3
         6XrOzuFmpM2eqDQFtxMGg2jahzIZsxMYixprZDbBQ1/7BYg8v2jKgGiQCBPirdJ2gzqO
         EIWqt485w7VCH2PeSl+ZXgaHdYequMO0erb/0SqCQp75XjxtM0/nqr5BbCTuZXeGuN2N
         NzU9FXfJcLlUtwLcWG/MmogdtrB2gfjoRUwINalb8ranb5fk0mltFtRTo9AjBF7Tk17i
         uMTjLmoVovD00fxdMdZiQwPMmIReqbCvq1Eq/pGZEJkwkGWIxVxwhAfAvq1b9Z0b0yig
         ovbw==
X-Forwarded-Encrypted: i=1; AL+hErGhblVs0Q5kYCQg1KljVcbVoUeA14cY2k6xqK9IgcgfhX7SOCFjPoGWcNNI9yQZnMTDo7pH7L2MTw==@kvack.org
X-Gm-Message-State: APuU4Z+cfcPa9/qkS7ek0WCKkXrYME3vcEfpoSf0DaW5G6PRK1lVh5JM
	O3RDRF4uGUvf/h8diBB7NbYboCXl7EtkePxIZXfMdd3znNDRO/hJtgUADnNiZQLi8aw=
X-Gm-Gg: AZFdTZdSA7ycxAYILxHYhfwCgEAf+EwJQMY7U8WXI2DpXV2W3ayuikhmLigk5Cmtnya
	kougfbWm65HDmIwvFiWuCYxQ08fK6ZdU5ndSfVSOV7xgV/yVcP3yb2n7bxuqoviFYkhd7pDnPm5
	xd8JrRk6naG3vPC5HJQo7vIh8DK/gPRRlDaoNOunzEe6PUjWcREik0X1O25cmD0ZM258uzyQvIz
	amar+F5NbxSFpm8nHqPBIXVSxxdYzFG82+Iii+wZbbmmHDBz5qpRWjeVy7vZQtm/nVTZMZl0Ypn
	o0Hhe6JhYTpn8dtVfMfwxOef5uBsCSLlLeDP357FAz/iPzvGxSAytNjTpO+aILmgHJmV0q8CyTF
	adnm6YOOfQWJeWri4s4/vSsC1FnAsWTDxYr05XMnLrx2d/DzhBO58obPMm4wRve4LKGP6rDc4de
	vgBmFdVzpji1ewQeVHihbd00/seWqEKgSfPdQA7KC6oue1Po5S35HTxpuvMB5OvEi3bhkKPanbW
	yvVfaLtoFkBWA0fjquD4oKAQPNUGLVWtZkiTX85xM5magqecHTsQxGMl1+NXtGRoHENnmkBIBcB
	HCXNV3M9C1jn18gBeIR/pFaAFZ8sJ7PPUtdWEK6NUSvMK0lwnXejIxTVw4mtI1/9GvbA8p5hWWS
	ztEMNgF1X0sKHPCaIgbM6Kf7ujnr7m3SlDfX7iOVhUcICCUUjUz7fZ0pf84pxXvUvzWzfNNGXOB
	K1HYSUhVTi5ZV5UBgPLcZsx6wi04jFzTrx+vJ+jdP9eT34EOWZryy6XeWzrEVLuufujHsQxP6sh
	gr5q/PzM1aMZRX0lFv6pA4=
X-Received: by 2002:a05:690c:b99:b0:8b4:e258:454 with SMTP id 00721157ae682-8b520436ec5mr91808717b3.38.1795890470399;
        Sat, 28 Nov 2026 10:27:50 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028d628sm106305077b3.8.2026.11.28.10.27.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:48 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:47 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Breno Leitao <leitao@debian.org>, Alexander Graf <graf@amazon.com>,
	Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 1/9] kho: Reclaim the metadata page left reserved after
	kexec
In-Reply-To: <DMZ9V6MU9XNZ.3J23SCKTSDHB@soleen.com>
References: <cover.1794383544.git.chris@chrisdown.name>
	<63ca64c004b296a998a3e531f8c0c4964916b70c.1794383544.git.chris@chrisdown.name>
	<DMZ9V6MU9XNZ.3J23SCKTSDHB@soleen.com>
Message-ID: <awsdI3VTudcIbihH@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspamd-Queue-Id: 34BA510000A
X-Stat-Signature: k7znycwzdw4prq65m79xqf6ku8hihhep
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1795890471-860766
X-HE-Meta: U2FsdGVkX1+JjLn8KIFlWWT/PoMJ4kJFhlKUNDbP+oKc1WQk4NwCnGlAhmt0whzrcvW3WbU83C7RX70oT1/agYV2jDhN0i3LG3C8Gs0OD3HuKgIJns5dbvYbqC23utH/RZTkFYTffC8RPGfC1PjkPrHbRzCM6zuJWneOY5CkNjt4+ZI9cdzeksYC9e/dO7eN9rrg//EYW21Z3wwnbuIRDehuTFd77YRhXOT4sMvex6UOJeZLPxOnfPLrNEjRNlwfxLqyzQ2IAwt7FqgI3H2Kzvdb6ipFIxQm+Hgg3xCiVMgRlwkFdAtgHxw8dIsQliv1wLXYNDutSPcgx1+6hmraqNRayaGFN+q5/Lx3zIgj1bNKBAB6o4eZsK8VLtUYnhtBNsUlQEP6CymTDO6NfT3qAxPq+ytDdUSIQGve5H/HGpDzOqF1xxS0ZhWXJjzQE4DimYvm7dpe6t5WBj6hDJm8ihecaiDI+KrSoCQiO1zXVhFHDd0PXaU6l3/viHQqgLdiKCwAWspehoylXkvtmPubBKMe7o4q5BFHWUDvaBj8U9OWwq1Hkk6aXBIAVIKJthvdMoSFH4iY3G2/+GCgBUBLyDoRujPeF/Hghq84sLWWlam6u1GptEm/wmwjgrASexyKX698ByIinmHSNfXm+S+KY4CigvEZAgO6SJUVe7N+WCOVXbgMnXZcGkPu0Pn/Y+tVbHJWyXLxrfzNJ17+ERlBWVcFwQ9AWyIH6l6oQru4a4G+uC+YqVEuINKpagtqdUN4z76iWmnpkq6aHN+jfalo0z9JMkMJlkyGMnKbAQvDuQZvThmqX2zfwVrZlxClJVGDr3WhjiKCgaG6K7yyrZgDdkeRJ0MMFCJyf7I+FoSjMjrgBQhXZqG49FXKuPAQ4YAt5Wq8AmN3FGarB3WYLmfUPi+l4gFVddNrTXPxhuYHO4ov8Gi6LGwfpnH8nnP8Zqse9hYL7aqNQtsqrpa3tOT
 GqnkzHHS
 21XdaeZA+EEUqK1/2AWcaL7jdDh/bvY3M4I+wmwsmbj0gOMi/w8Fc+OOHEBopi6ZJ+y/CUBPiUwcx7fyzpAcLRZq+1j7q1N3ia7wSDb/ARqZqXmaDfiRXl7DwC0xsSmD/eYB/4Ksp8D2oaOv4/HRYrK5oSIuVX68ZbwD2H/s4Rwe4U5C8Xtyi3xaPSPXY5q8WxJjiBskhbd5cdN5isckAQIDv4AWmtYWA8Egyp6547v8go/Z4cKuYRG1oGzoldkRlZyRJBcoaXXXsf10c7Cr9JdFCcQfgTrt0vBNPdUe3290YEDLY1yos6BMve3sVjJEFqr/rYZSHtevYScLIDuuH6LcsncNxl8Buma/b8+rAmN/KbIa7RYJr/1cSqCP4qutZ6YgqgnjGaDMrCQVXM6zVeceQUeLS7mXq9mcOiLGqFpkPQ78a9zC3MQTpqAGEnD+7QH7tAbCEAp1nJYmH7NND7i9wD54r1/oyLYn/9lWF3mHpEAf8hr9CRSPx/u8+FyPLWqXuJ0uc+lCMnvM3Fuev18xgyQ2uCnFSSc/+zbNmC+nUCuxu1ensAs820Vf9lg2IO2yCUeDOa40BUlkWSnMdt7s2jz7UJxD9c+C8M6LVyi7YHlQuUO9uPY42Vphpkl2Nzir68qAX8Vqv7PPe15Ihge9hGlaYf9oMeWMMp4w0hbVLOsI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Pasha Tatashin writes:
>This re-ordering can be removed, now that we applied:
>https://lore.kernel.org/all/179508700586.361583.12491114908870226409.b4-ty@b4/

Oh thanks! That's great, I've removed the re-ordering then.

Best,

Chris

