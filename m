Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81AD7606A327
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 02:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTOY5UCd
Received: by kanga.kvack.org (Postfix)
	id 82F6C6B05BB; Sat, 12 Dec 2026 21:28:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8073A6B05BC; Sat, 12 Dec 2026 21:28:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 744576B05BD; Sat, 12 Dec 2026 21:28:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 468FF6B05BB
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 21:28:24 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id B7E951204A0
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:28:23 +0000 (UTC)
X-FDA: 85537375686.28.DC10B2C
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	by imf08.hostedemail.com (Postfix) with ESMTP id 077FF160008
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 02:28:21 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hTOY5UCd;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.173 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797128902;
	b=RUv2DG4/k0wUCLV6+ZEwO/QB8JM2TeBcj+7BzEeI23Hud8hxY7ZrNW6GLw13KKCb++LXe1
	AWaHhWzQ8y4ZxoeeAc6WVgttKHa7F90rVaWhWEfMIw8JF5Q5lB4DGFusMCV3NWakxIAWen
	t4jaeZ6A0JwcXUFwM0Y5rtxmRMwH1tA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797128902;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:in-reply-to:
	 references:references:dkim-signature;
	bh=Q+kvZqn3xnfaNBtsoFYrYiy+mrq7o6wa+PwCXTjUZUw=;
	b=Qmd8hXXlkTg96NgMp6vCzszF37Pb9xl2EIIyDGzL0B8fiv4GP88zTwZyW/IBRzZf8U+P9d
	Qfb4ECYcoAACOOj6N/wURwK2nso9DGsZYc7ETw/MPMVZuz9ne8rUKBM8/PLnrl6POuMucP
	6BOidjaeVYv0ImMacdC2jBfvHNnLsZ4=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hTOY5UCd;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of ritesh.list@gmail.com designates 74.125.82.173 as permitted sender) smtp.mailfrom=ritesh.list@gmail.com
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5565533eec.0
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 18:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797128901; x=1797733701; darn=kvack.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Q+kvZqn3xnfaNBtsoFYrYiy+mrq7o6wa+PwCXTjUZUw=;
        b=hTOY5UCdvGhSH+dtccJSlPyxJzRPUpKCFqrxdKy4UrhYSvF+talw1BHVFnGo48aPza
         151SZrEtfHvvsKtX0dnWVGYdtisNUVesw5JE/4WiiX4mHcHU9HLTxGlo40+hUFljEBIc
         nJjjsL+peyRzPrJKKvVuziKWXDh5OMc3deqxSTfPy95a9DXCR99IDI9USZeyM1skx3VF
         MyZJWDrjKLeQZ4jFI2wIZZ+yT1O5faS1IHH1Ua1cVMCv31pmHXUZEqHvwKPuJvgGEqkV
         tyncjHKdNUbxgrxJQ88aA+RR+JqY3X0ATEIxZRZ7Z6sXQ+ttgpU/IMFUt18WupgAwxOL
         lvmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797128901; x=1797733701;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q+kvZqn3xnfaNBtsoFYrYiy+mrq7o6wa+PwCXTjUZUw=;
        b=l8/lTKX3pGKYpvAnKMVIfXB3d8QfA8NIti/7abQredU4m+grhNFxz03DkZ2bsHr+zq
         9LDUBoRlC6Wfh/Ea3N4uANFTCbQFJbH0YIgh4fiwmomB7Mtxkjb3btWVKz9jBBrnPoVw
         59aJLXG9CGKsOB1HaOeBvt2Q1LtL5T7jGpGCGrxJOsYMAW9VQhvwfOsnsPfauhMsrdo0
         3Qnsf4jfNScsR4Dc1OyNFNnKE9ebk5KpjqO6vvtibOyWGpKVF9rCZRKIC0L3w0w1lsU2
         tU7FFKiNnwTrRufdJLh4jc2zSClp8OgKF1w/ZW5xDbt2oiiRSiPMKe5+ku8PqmDfyObM
         4CrQ==
X-Forwarded-Encrypted: i=1; AL+hErGN6Tz8KYmqv9Ldk/J375odD4bfSybpRr3OvnrmrREzUYI+IXrQKf0/i7yVALefTxMd19TNNnIxFA==@kvack.org
X-Gm-Message-State: AB4q+uGLDA+UHYBJ51pOdNowav1r4cjNHlF7gkdc474zpXwBarMHBxKi
	7VJoMlKjtw9cxtzXcrjtk0Ug8QI1e9T66uKPpTVhvxXnkPRI4XWm4enl
X-Gm-Gg: AZFdTZenOxHik/duAidnV1W8SbUku/5cTwQw0yKt+RuLqo6ZornjabWUxOADaDqYlpx
	3ehELerKP3aJZUpmb3mGiBUN4VGH8jvYJMGgHLRdLS7Bao2ABZUe7tJkQZ9JjHn2HNjEU2YFyqs
	YEoUqzLRcx16yl9kFVIpBE2LqEq1uGuHxZvr1os5RH6eMT6n74iP5k8fQ1PRv3dkPkHBxmCz1vT
	0Xjj2vrybezG4+bCu5Ryvccfun/9os0oaY8hemOqqWxiWesHe6QzMy6MUWbqBpA8uLWE6CbyH1Z
	DmXs1JGQdne63CxcgdQ/MiLc/+oBp38AvWCrDN8gBehLRKd7Owwo6TPJOdMIWHOizRzLp2KQHUk
	RzU4sAT+bF9/61oopo7RE0oggFs6ZJp+MVFg9R0tuni3rD/71+P88E8LCv9qATRHSZwM59+1ix+
	l/ZYOuW2PHxHlaGG2QvST34DUEBLPrZasrsynq4pup5Yo8HEXsAQ5f+2/lQLyh7h7N/IVIxFzLU
	2ysSrQFm94lDxx2Rkhrs1OOTSC89yKBOvDAneKauC8Efvd8ygdmQYY8OAgmVP3KXaiCBCfCiYDw
	r8hV9ldVxR19QQPJuI4nX1VMKfE=
X-Received: by 2002:a05:7300:8188:b0:384:e31e:3c58 with SMTP id 5a478bee46e88-389fc978eb3mr3192258eec.33.1797128900624;
        Sat, 12 Dec 2026 18:28:20 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm12716007eec.22.2026.12.12.18.28.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 18:28:20 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Muchun Song <songmuchun@bytedance.com>, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>, "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>, Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang <lance.yang@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org, Muchun Song <songmuchun@bytedance.com>, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH v2 7/7] powerpc/mm: reuse generic HVO vmemmap population
In-Reply-To: <20261205032627.4745-8-songmuchun@bytedance.com>
Date: Sun, 13 Dec 2026 07:55:40 +0530
Message-ID: <tskhudaz.ritesh.list@gmail.com>
References: <20261205032627.4745-1-songmuchun@bytedance.com> <20261205032627.4745-8-songmuchun@bytedance.com>
X-Stat-Signature: enze8h1nkorcec7oemzackzonaj7ydba
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 077FF160008
X-Rspamd-Server: rspam07
X-HE-Tag: 1797128901-247927
X-HE-Meta: U2FsdGVkX1+mxrKa2lsdgeinCchB/anIaUgyylhRSY6h6snK16kCZ3kEj4Pntlwyk4EuaRbGAvup3TBR5WgAtSTbPae3dfDDzhId1H+Klz0GZekROO9jaNWpbdj+oo7Ib9RI0Jjo4WkRKPY63GSxOoMbbQid5TCdkmWFf+uiHo8Rr5bQudfd2eR5HmXZR+tls+uEghqAiDfnfAeriC6wmprFKpICdn1Cc76mpt4cXodlPSKq8UuyWOP0W5LBXIlRm+IUWAMNRgouczWwOXtIQbLbo8JGU0r8rfkykeOJegDlhkjlq5SxiZnhpip83iO/J3xQJwBHp6e0LXLn2OuJEufIR3DSNlffJOz+jM4I21MCy8qjwWGshkQrbIUgbP6vpiqzKfquE1bVM2eE5tvjGPiU4qemvL0eStL8gA843n7q2llUSnUPwXPE8ECX3TZbmXTuYdi12Tv6Ac6nzIjvj/aliC2Y7zMCXbRuMXRQzdlzqMAXN5jcj3wQWz6SQgp+hx/NBbTKa2oACfuZSjNEr32BRD3AFLOSl4+WDDI0WAZMb0nUHm690VahKMukAVyfqeN/Jm7PMahVDQUA0ABoBuRRlXKwdZ+d3zFwQH213TtvlYjiOzYKbH8y9DXBYWQ31HwEXS+TMRIs2N0TzGO9PFHmJBmuoGusQQQOXo/bhkc5FJo0jlkBBM8uWOD/YQSQerJW3nD4ElkVs5KQigrXRieJUehKVT2TOwB0XNTQxW9XzdIfg8d1bhAY8SwwnDgOOsPUSWF/IW7fy7f7NcPfU45CD3BwTOXK5AHQTnVnOCshT4JZoaqX0+rmlzo8I3B6cPZ1gX2vh1f+aXZDA3hcULHYvIGU7cv6QFDp9PPl/1F9BGA/xNBs7l1PWE13G0MT+o1HfRgg60kAV6Tv/ESi4hHbz8ygI9eTIYGFjHpJ3t7/TZa50VSQBGECjFceUqln/tMBaplMMw9VoBEG6l/
 IBK78dn6
 4y33Xf6nFkoayzJvQPgKeZPiXFqoMwxu2KP8mMeUEw5ijDP09MIBs76su9va2aqES3RNkMOT2CUl3AzTNcGeigkNW+0bmPw8N7SxicHqSqPqppYgI94aw6k/BraigkxUYt6IL15mG5sbT8VO+8TIDifoSmxad+qT/VPPm4SzeZJwJpE3qp+oS9nXRxwwXr75NjfgwjjeyjArtDoiW4OXhMquG8EAzX2J9e3QSR9T7Sw7PekgFjbaspFMKJyLa/SnqXX/BwRC03FF3XnI+O3fRHmKRmOuuwhgnwbbh00zPPNbGaMU9Q8QxugtQXjnKTG17Djwl2AefTH52He8OKR8MvHalniLY93IIolPeIJrh7+Vom0eoFUzpwKByZCWa9mbjc17DhafkDsE0YX5Nee0uVjXj3j8ySjjQKTsEmboMzxqDe5+aWw1sIEHIbgEKCmGrxMyB3Hv32bDTQd5bPmH/Z0L9bUIYDbvpBe8nKkWqaCST8lNAd7dcsQ0YrcPcaPCmzuAu0kjGOYtx3KzKKYGRpXQKOEQ+XTybcLsJtegOJjJ5oUcGlXvEEh2lAkcenwlkBrzY6eSrJujvPhRheiyGI7wz/mjvcGyiEyoi/djxwuauv+9e9Brx46YNeT1w+AgAPA2vnPuQhNERPQF+hX6YNDeNzBpoqGke1Rybe1Qv1Cfso1JPJ/DaQEd+WSh9J8XNpSv0IpziCi5gVWUBolGgOSzeB7jfwJjFi3JM
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Muchun Song <songmuchun@bytedance.com> writes:

> PowerPC radix has a PMD-sized vmemmap mapping that can cover more than
> one sparsemem section, so its HVO populate path handled preexisting
> ordinary PMD mappings while populating an HVO-capable range.
>
> Now that the generic sparse-vmemmap helper supports that case, switch the
> PowerPC HVO path to vmemmap_populate_hugepages() and remove the duplicate
> local page-table walk.
>

As discussed in the previous patches, the generic path now already does
what PowerPC depends on, so it make sense to switch it to use the
generic helpers.

> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> ---
> v2:
> - Collect Reviewed-by from Chris Down
> ---
>  arch/powerpc/mm/book3s64/radix_pgtable.c | 150 +++--------------------
>  1 file changed, 16 insertions(+), 134 deletions(-)

Nice cleanup! LGTM. Feel free to add:

Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>

