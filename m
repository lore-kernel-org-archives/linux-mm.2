Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5689606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 17:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=LqMoigku
Received: by kanga.kvack.org (Postfix)
	id 0D9B46B05B6; Sun, 27 Dec 2026 12:05:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 08AD56B05B7; Sun, 27 Dec 2026 12:05:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EE2646B05B8; Sun, 27 Dec 2026 12:05:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id BB6086B05B6
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 12:05:48 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 297F1C04FC
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 17:05:48 +0000 (UTC)
X-FDA: 85590389976.02.9F22FB9
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	by imf08.hostedemail.com (Postfix) with ESMTP id 2EA1416000A
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 17:05:46 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=LqMoigku;
	spf=pass (imf08.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798391146;
	b=ej0WXXwuJ/rLlSV4aJXO/Q7k13DUNXmxOWx7HfKsPsUctEn8xZ2G/xxOgjwcN5PExWepuY
	8ibhPnAhTsBXoWNL92ftRghHNGPLufU5PeDfLgZkAQ3+cdJ08JGcDm42Q9YHGKVYAl7AsN
	kJyc85JBGK8YiuvJ50z5CxL2f2Hjoq4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798391146;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=m5mQpjdfowwlXMy/+20lLPArYzSpbJnY47ituRJmRSc=;
	b=aCePDd1uKfhUdjmezdazW3pDc6ySBSrfafrC56s17JYdubWe+LMFSmyZyzYaH9mmlx5439
	mZKM7F9DaRQH3pjxoJt5GLfhHECjCRy7kC0Dt0S0PbINPaf26D9b2eAMcI+w8C2LnHrx+M
	gBwuByjgSVMpSR8G4khOpKVfYfvBT+E=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=LqMoigku;
	spf=pass (imf08.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.52 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efdb556955so2477318f8f.3
        for <linux-mm@kvack.org>; Sun, 27 Dec 2026 09:05:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798391144; x=1798995944; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=m5mQpjdfowwlXMy/+20lLPArYzSpbJnY47ituRJmRSc=;
        b=LqMoigkuUNHLsktY2W1j9XTCIn/Z6b3dsxqcjt8NLyfYu2jt5aInhu0mmE1uGlUirG
         06r5fJjBscqgRgY88TynvAW+XY+Yu2iDcAL3kHcfrZN5/b8VBbBkyVKwl7zzk/eWu8gL
         y1uuUAMXSzg7X5IaWYPiCODAWx59MVkNIWDWk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798391144; x=1798995944;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m5mQpjdfowwlXMy/+20lLPArYzSpbJnY47ituRJmRSc=;
        b=JO/GN8ztBD5JEY35R81OEfljKeVl/CU08ayW86tyNGAXpJWcV8YYnw4+R7LR23u7ue
         oRrSn2zrsGqlZqWVMwWj+fMR6L8XhageMKS1aBIRtHvxxMnDmEDq5SlHk6uB2zC5sRH3
         kgTAk5AOO+N0Ctyl9Fk0cQqYeHTcuId/9VRKXMW5CYsfrlzTGW2cONUGHyiaGGeb1T9y
         3a3s00qMbKIHaXngnOpCYpXUkSdoB4vmEHkTumm5UZCUcJ9xwXLjP8RtXL5XUW4P+DQA
         bDtXigvSjSnTHKsjhcKCO4lK6iD4I6fbdEmU0y7lB9zvxT+uAS5NsL082gbwUCkbcXFv
         NHpg==
X-Forwarded-Encrypted: i=1; AL+hErGBX4LLNIlBCEZhIcNwTtnez1V4oxpT+xKlQ6sFJlIlNuxVJ8eVb5gcYduXi9RMMGXZcNA0rky0tw==@kvack.org
X-Gm-Message-State: AB4q+uEdnQwrfrcd0+MHyr+T30FmUe6gHsz1s+7WYTZgW4eMQQsz4mq2
	AeuyWc/9pTVfCAd3ELtqcvfeF4QOOuTDz5NyNsyM8+vEM8Y5lBzIHhABn+jfyt2YwPw=
X-Gm-Gg: AZFdTZeSYREGq8W5BXLpiEuI0LT8HXhhXRc8GwH+wF2c/LfE1snx+HngitMpaWNKieJ
	f6OJ7owXX6T4OTemVLo2ofk46NYIfOpwqjH+iPyyZpASO6s8eh8+sfA8NR5ylJOoAelhN8oDXt/
	gpcYs0uhf8zhTE9XOz0MQC/2sl6eWmcLQRKpyzqFq4uDZ1oVJYm6Sco+ZYorWMXPaOhOPpnRKjV
	dJAuxu5cDrRd+c/stAK7WwvZuCk4gPG8NVcWbiQG45194u69iPXb7SdaHoxQtcX8GgCyu4whVDR
	rwBjgrJkd2Pf0tAmnvUnStnYn9NwsOfTdi9KRz+EIr6AhexV+/x8qkW/PLzZWzJ0qjN8fyMIME3
	SooqyZJlIz26w37I7/2f3A0OCeedHHty9v1o8ddJHOL5vX+V7jqm3f1o02pvjx0HHIvakZPjX4N
	ATH3OkZdpZDjJT+3Oyag15KNzZYyFwkk4unOOsrbS6NI3/jfCD4lg+F89ZZDDJVytFjQxgi2cX5
	I93fMWaiU3ziAiKy+yyoEFrS6Wk8Yu7SdDrJUrw7adZDA6vzw7ls3KbsoyntblRNJjct1l6oBbO
	5zI0dLrRsqbSHu2OT0uG1jP5dulO4ACa+tO37szqWEJTjtrUBZKcyfsRbjMxtIhnpfLkgITjjpk
	xGyaTfg4XntVrzv5P1z1QHR8lw7KZyrnBgdoIWZjzFGmnW7IUV10fcg1SWTkNG4YevA/pDlHTZd
	Eym8+5TVQW6LqSlp5e9nfJ6VRMy8UliHg2qt7GkSH513cV52svBcRRcKsvzW+LetLpnR4NbOl/1
	kSv8UVf2Q==
X-Received: by 2002:a05:6000:186f:b0:4f1:492d:25dc with SMTP id ffacd0b85a97d-4f1492d2726mr24042212f8f.56.1798391144184;
        Sun, 27 Dec 2026 09:05:44 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm53915024f8f.23.2026.12.27.09.05.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:05:43 -0800 (PST)
Date: Sun, 27 Dec 2026 17:05:39 +0000
From: Chris Down <chris@chrisdown.name>
To: Jiri Olsa <olsajiri@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>, bpf@vger.kernel.org,
	linux-mm@kvack.org, Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Federico Di Pierro <nierro92@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	"kees@kernel.org" <kees@kernel.org>, Jann Horn <jannh@google.com>,
	adrian.ratiu@collabora.com
Subject: Re: [PATCHv3 bpf-next 2/8] bpf: Add user memory kfuncs
Message-ID: <azFFY6JPXG5F35PT@chrisdown.name>
References: <20261105102343.311331-1-jolsa@kernel.org>
 <20261105102343.311331-3-jolsa@kernel.org>
 <af5933f4-4306-41d6-a5de-c78d1aedbf75@kernel.org>
 <ay_cEM8Cbzp4j1ZA@chrisdown.name>
 <azBGOkzK6Ekvuheh@krava>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <azBGOkzK6Ekvuheh@krava>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspam-User:
X-Rspamd-Queue-Id: 2EA1416000A
X-Rspamd-Server: rspam03
X-Stat-Signature: bsbxmbu6ddpgmoimukhtojz35rqxz6j4
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1798391146-731107
X-HE-Meta: U2FsdGVkX19AKpFBx0HhY9v4h0XfKWsTNxIWHLMS5dhsf2/nBnfyGvZGUBTujpP2oq31dc0JNNz3cLx/OFi01RCRMvsR+JkrE1guQkLIaJy+uwyF1n1k9XMOLBjRhU9A9gKWDAxJYnyN+i36yydPUpZNdSMKHq2ukctYbejHXcFNue/NnpeJV39oh/hJ0oSTmvKFxFKUwZHbqINu1g4FYHAIexDJLvVhBRd3jAm5vNXRGSsdGdC7MX8e7dRIPP3avjvEctMe4WqzkKw9EV8kVqAXHW8EZIe2a64UcFVFjGs6xNKVUf2hVXJnpFHtADMc4mSDR+vLPndAVYb0Ur7kymDUrVB+i/AsqD0urZWEPmCqySWyG6R7H+ocy2u/FD7OHc4E8A8RNLkuz9AFCoRs2rJ/UcpNQlJQZhw5N6FFF5S6EEKTr6cnyRnG0uujdn2s9o7KaZ5nxuJdKO+qPhcpb3v5tR8rjq1cDN3xSKr9qHMTdfEvaIQzksJENAhk1BuSZINN3esBe13lckd7uFT8EJV1YrmO2bzPFvOJOdfJ4GeGu0OAXPakUobh/i11Dj1Q60Fg/7rzKin2Wdx83csuUvf9XU1W11KQKP0bvN7g8yZpR/pMxuo1pvarHYzXBQf8QOJBRCBGlp8WBk5t680HOSw4xt7F8higPOIikxTDPGC9kfpj4UdPLTX6ZpkIMgy5t0JlOGSla4FDJ44FTqwMIfsMgrpiIx46+KqvXBFSE4a5YV0Tkna/iUMu8VfyTHVJVxc1Btau0XbTMwqNpvOwiNS4u14kSzB8LseLTGn9W/bLVX124kvqpoUs/wxfykrkxDQ8uaEGb3DvM7kWAwmMqCwXaLJQVCv7dxFnU2Zhm3f9jZmKr3/KSr0GaqE3yqepElt47RZq8cItdYmYef1WL+TqCw5xnb/C+BugYLOtwEMSu8YadhCALYuDoi3DrW6tQsKvs5DqNT937Mqsgrl
 6bUWMi6/
 GBJ/+9riaCOI0YT9zGuqSZNIUnbbfSdhfTEG8ZHi8TBDF7oeQe0DgHF1cZ5sQiXawnhyE+WkcQVBmExRA9j8x1vgTQyG02NFQpmp4IT8NR5E0uC+0wQGN4UjrH4zozmO9bwQuLpNz4yMlNRHENb3KUUxZsZkeSPolG7/HQZj/9pepjmTAVmcSGN3cOGCjiwZnb0VhzKm8W6iwyYnRc7Y8vKugtbV1LjV+vBzdPUDzUrhfzyZJJTNC0vMxGYS7zb5IV+1uvmvKosYAHGMaKS99IywLrpzEHeV8JISWxCHRPO2rCjD8RDzh6nVL5jJJRSYGYlILSfX7vD94X4xWBm7hFgiYMz2lQ4rc9sNqp3KrQlW9e46jqHq7hNRBcJCgIswch3s0W8oScxCFRr5W0ayWFrBkDLkKSA1OMWlP3zaCGEnW1LKCBVIw79iwkf4+hfnvXfCdsa4AhbPucVdpzJ/1HPJzl3a8Iuy1VwvCAdqg1ujfrPx+uYrLa+5B+0xfelqSYzx2WrYSWwjMlzqB8NDeZ0vjQF/IHV03f9ROTTZg0oJbihYcDxvmfdcdh+G9FSyKvOnS0JEZHwaQQJjL12HBOGiGMZ1OY9Rvw5XHtgEgUw0a5JBlqixQtEb2rA0Si4SwNdJfKt11Uwo95Ne0JHoWSKTXy6+5hbds2mQ1TYYG6G4UrhNP4KgKKd1T1YV94ZUFhZtxnPnF2/wErSqw0kYmq3ZeyTnN6SzcCL5B23Yq1VKpaesPf0ERs3Egq1WFOiJqmyDVsoVmwfXXQj/XunfCwtSy/AFnZ2qMfei1lumFo10hbKpPsYwzadqfQA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiri,

Jiri Olsa writes:
>could we add mprotect kfunc instead? both mmap and mprotect kfuncs
>would reject PROT_WRITE and PROT_EXEC used together, bpf program
>would map the page rw-, fill it and then change it to r-x

Hmm, if it takes any address then anyone can still fritter about with
.text.

You could of course limit it to its own mappings like in your RFC, but
changing them to r-x will fail if the process uses PR_SET_MDWE (eg.
systemd's MemoryDenyWriteExecute=), whereas mapping them r-x from the start
is fine.

>in both cases it's the same privileged user who decides what gets
>executed, it either puts the bytes in the sealed file or loads the
>program that writes them, I'm not sure what the file gives us on
>top of that

I'm not too prescriptive on the exact interface, but for sure the code
should be complete before it's mapped :-)

Happy holidays!

Chris

