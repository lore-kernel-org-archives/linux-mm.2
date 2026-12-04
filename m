Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1186606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 14:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmOrVhB3
Received: by kanga.kvack.org (Postfix)
	id CA6186B05BE; Fri,  4 Dec 2026 09:50:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C55EC6B05BF; Fri,  4 Dec 2026 09:50:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B458D6B05C0; Fri,  4 Dec 2026 09:50:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 964926B05BE
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 09:50:15 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2E90C140408
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:50:15 +0000 (UTC)
X-FDA: 85506585990.26.D7A617C
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	by imf01.hostedemail.com (Postfix) with ESMTP id 5E6E64000A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 14:50:13 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BmOrVhB3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.171 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796395813;
	b=Y1FfvnWWHGP9fyopzidJkywRktjbAus8XEG4U5uDdO59WmVrQS7ZJbEp1a0yI0TrUDhZWX
	GoKwacFRMfi9YpzgMB7fWT/oR/SnY1GqsoR6O3Z8mJIYlj/TsjSS7HPoh9Uwkoz6d+RSfB
	MJCFUWIVc/GGHqfZvlht7OcF4ZDwjWg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796395813;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZCLJ/BxjfRWodY2RTqP+Pw0CJJmqi6GLtP47787+JYQ=;
	b=ayVVO5Py84bdDMGf09wcO3Dypw24GGrIk0KEnfOhiquNXXK92g/KFPgrgOvBqDiHVsOEUc
	dhSwYYvhwu+0IE3PhhI/9vCd1pf7QHRQazlC24t4Egzjr5iCxm+qpCsTM5PhcPMxTIS5fM
	c2KrOMp7reQTduSL5ITIvF8wN2ib1I0=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=BmOrVhB3;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of ekffu200098@gmail.com designates 74.125.82.171 as permitted sender) smtp.mailfrom=ekffu200098@gmail.com
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386ab9ab619so1644393eec.1
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 06:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796395812; x=1797000612; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCLJ/BxjfRWodY2RTqP+Pw0CJJmqi6GLtP47787+JYQ=;
        b=BmOrVhB3XTSon0r0vtFarnawwKo4rZzoOMbM0vbhXvR6o3WMSqmueYyyvGaCyekTAO
         YtWIhwnP7c8x1exdzIAQOd9oqtphzBaMw+PtVDHWnQ+3jy6dyZkPAjUyEH7alVVLOUke
         /+8MipSJ1YRrsI/cvAHicQiIeHgA2QwTHmNGp1tcJfZc9KLShG4ZHF+oSVtfr5GPwP0h
         gS7ZfxEvQvYDKU9rg7M32Ol16cy5wq+m2iMNXOAxfGMrRgmKv9gBsLIuI+hWS0/mEwwA
         5gP7MB/hkvpW5SEiz3ZD+lqVByjSOLkci5ykS0iU0R1bmP3fNn4qjgKROIMNJWV1eH8p
         PqSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395812; x=1797000612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZCLJ/BxjfRWodY2RTqP+Pw0CJJmqi6GLtP47787+JYQ=;
        b=RkcCD5dO7G9wbWqagmgq8aLTM4YPsI3KgyKIwIm6HQ5J8kRmtqQr1dAGHpqGiq3rMi
         QcMb1vZ9UdMmbYOziFniVyr6dqo017wI12WfaJheNh1CqHNFLni79IAveCyiX+broqVD
         4J9WjA6JMj13hu7ZTJ8C1BGfIMgw15w5C4vqBkdi3NNd8g63dXiUmsjhSvLPr997tdUC
         FAeLX2675c6ENiu3/CRrT6mHPlSmC8vNExwa1fOqYVWqOL08SSjZSsfmo3ID7lNOhy2D
         Ami7HVN6JutvAaBme7WEtmmFIt6tRgqyymSN16Kdz/C1tzqZhJkeRX/9N38Nx65oZ6nt
         0ErA==
X-Forwarded-Encrypted: i=1; AL+hErHs4KIOGEuKVvhpQY6j5Y3V01DTJaD8AjUzhJBXvRQo9oXaR+YlathGf1PhNdruSjofVs6WK46jbQ==@kvack.org
X-Gm-Message-State: AB4q+uHC9TKDqUpVsH850qsDKQ7vRhc9FM9oOBYo/3YhsrzcgaZo25Xo
	oYgfaG8wrRea6+ZGPw9D0syeZmM3uhc1edM9TLEMwPESMMtkIoNSh0uP
X-Gm-Gg: AZFdTZdx9sCPlRZQlMP0nKiTg1RRHWRA0ZtVmk4KJDHZaOC6YQQNAShijYyigAHHaSG
	199Pyg1K+G8VwpYPVAnUEjUZgbXJaRpQW8TKlSFL3gt0zmAQw1clzsr6uJyZBrugknCibPMrLM6
	8B9a5VHa/HPuyYBIlFqDjyKW8qbc3+WTqtONgXRPxx6U8A4iWXacrVnYPnmXq/yBxCYS0YECXev
	O97T0TXPRAX2h1eIfbG/SKDfVYlNYqoqTdUfktTUkLEheC4bdWujgmYl+/Lt7KJoRkwHNuamNE8
	t9iusl/BrpPYzid/WPXiJPIWgrHYg4rpdO2Jvus9WtItKwl+uPTADR8CRyU4dmCBYQEKc8cRCer
	+WLKC9LrlfZD8NF2j3FWxCg8SJe+3JUNM37vfWKslELjorfBCGFzbViqQ4VRWJTI7nCEaQCzQC6
	9cOe92L3T3mDpqSwPr3hPcCjupbLoCxs076UzLRVLpDZKiXCz8YwAKs+QVT6ozGETowFidgPBLZ
	zgtNZ1QNhTQjS9VqZvCyUjomGM8q9fKsbkZOZjgMUeIrlSAk4kHrPMbdV/xXg9eyWIChGs7Banp
	ordU+W94N9CPazY6x2tAwxE8fLtu+CeVqmZxZtOQQHPYyrI77W3uv57bYFKItnH25IFZfnPTHQ=
	=
X-Received: by 2002:a05:7300:ac90:b0:387:4916:5f47 with SMTP id 5a478bee46e88-387521443ddmr2396503eec.30.1796395811894;
        Fri, 04 Dec 2026 06:50:11 -0800 (PST)
Received: from ubuntu ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm9873282eec.0.2026.12.04.06.50.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:50:11 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Hao Li <hao.li@linux.dev>
Cc: vbabka@kernel.org,
	harry@kernel.org,
	akpm@linux-foundation.org,
	cl@gentwo.org,
	rientjes@google.com,
	roman.gushchin@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] slub: avoid duplicate trace_kmalloc() in __do_kmalloc_node()
Date: Fri,  4 Dec 2026 23:50:04 +0900
Message-ID: <20261204145006.1996350-1-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204042323.94164-1-hao.li@linux.dev>
References: <20261204042323.94164-1-hao.li@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 5E6E64000A
X-Stat-Signature: o1xt7wah7q3dscjk5rdia9jwkg6okkd8
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796395813-75963
X-HE-Meta: U2FsdGVkX1/svKm+tBewJHHontnrnjl1yBiieNcs6LIgJYC0WMGP5js47w/DtVEodSVa+5VhXcEuIMqn+z/6y4+MGAaZJxfxhIyqkWaYXrCzhNoS1XADT93K4m1oUTSRfUJIbOToCe9SV5c2SPkNBq6MjE6X/b7xlOObmpTLQuJLZm/biIbsfGhKj96pZqsCkwG3AK8xfNzoJUksR7yfWN4j/YMEi+ut6/QuNxteMHEETuqdFqWe5FFrbL+M715N+9atbK36/AalvlrsOBj0c314Vzkf8FbkcYdFv8eaihoU0zFwSRnCCCTTOdB/WyIjWu0dCAzbMj8I7/WKPFHfrUK0X5fiKVCAM4T8Am8B7VhbkXTFIuaTGlnLDcJmMwLc2fu0c5DUpynCeVRdEEwYqxHG4FeQHLbZ0l4sLaUGnby8e0Xlm7ybGje3VBOIfi46jV3TMsNfVaxKK0dZJpbcwBRK4GVeo3chI3wcC/P23hFjs/866e4auwsLI5DdBrcWLIASE/y6FnRM9NSNWk0b4H1mJBKqageh9tZspSQ1a12s/+5pBpxzyb8/8Va0SpTaDAlsR2sp174/fW2ikJ1InAV9aNcD090uZKXNUothM/H0kvkr+oGCz6R4mljg3ZyRCEYFtMgRfU027B14l75bCE6fHCUG7fgtESt0cAQAISspadOKoVk4zCuZgc/n27QUGK42k9TEfMog2W0sG/AUhCpzw7S1XuLT6I/hah+iA+phx8e4CyQzpnqwj7sd4VlSP39WU35K7d0DHjx0g86ADrt2IWuu7Mdm750UcwyI1iwm2sdKo58DCNK25MGL9BvlLotOhVS6w6j77UgJuoZMqOcROzahIr4eoOccFoeUKGk554YuxEwS5O7YwDP+DWVX49d04dHQ7mZ6BnznbuCQMTI3p932NSswG4BXi8B5nm3MK5m8Wnak6IiK+ULjNvtnl0K0CtkkE4nps7Kfzls
 mN7sxvQh
 7NETwr8So/aWZAqaf9zg8P9woIXVAR6Ryvh3qFflJAFUvy+wtSFVEmaiMvuEkC1yA0GwFIuqlzIxUcPKU4WRxqMFlpJR8hFYlk/UlQJ2QXEjB/4wbDxLdf0MCk1Quz5/nPJArMkRBjI6CQAdyu/MkQ0Dlx0e5bnmE5M1tLrgq5Lv0JUnwtMn+HOQQgUm4hmDHug1P9EUjMPn+lmQ4PUTJbgIG/YYXxZ6tgydzd11ZrQAA/8A53KO3wDwTq0uiB3USHI/mQ0dSkd2ioIH76LblxOAGjTowuAdAahIeQ8N3yiGayHjNzI0PZTzIQn1useBCvn7yietZIj5Cxk7YDBFNV/98/rm7xGOZpBezbuMrsrZYbKLkn8M3ZG+e6B2x52GIXfV/EFWE5Xeuz6Wk72bpgDbcB7W1NVfvMHH8uweJ0CSmrDD+ucRiCD17R7AnwDRKERYhEH+09mzqV8mH06SrlqTXfKxgX5G0GS7Ss5tmmZ0I3AbqsOCZnVfMqTtq/CFCKNluz50UnBHw0oBUB3/4af4ZKQOsSCwUmDg4bzJkyW6d92GtAA4rVmF3ONpzucyMowKYdWWbB/V3VypnQGg5fcu4pNJFx9fxNfYclFYWAk/lHgOLWHNPr5fJu27DA2n9ObDwA+TJcnZFNF7e/oqQ9KFY+TOBRXUb+FQUVHe0HfXgToo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 04:18:16AM +0000, Hao Li wrote:
> The call path __do_kmalloc_node() -> __kmalloc_large_node_noprof()
> results in duplicate trace_kmalloc() calls.
>
> Since __kmalloc_large_node_noprof() is a thin wrapper around
> ___kmalloc_large_node(), call ___kmalloc_large_node() directly instead.
> This skips the trace_kmalloc() in __kmalloc_large_node_noprof() and
> eliminates the duplication.
>
> Fixes: a0a44d9175b3 ("mm, slab: don't wrap internal functions with alloc_hooks()")
> Signed-off-by: Hao Li <hao.li@linux.dev>

Make sense to me. Thank you :) 

Reviewed-by: Sang-Heon Jeon <ekffu200098@gmail.com>

Best Regards,
Sang-Heon Jeon

