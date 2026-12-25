Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 67DEF606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 25 Dec 2026 19:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ma5tcwKn
Received: by kanga.kvack.org (Postfix)
	id 484C76B05B2; Fri, 25 Dec 2026 14:08:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 45BBC6B05B3; Fri, 25 Dec 2026 14:08:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 34A296B05B4; Fri, 25 Dec 2026 14:08:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BF9226B05B2
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 14:08:20 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2802D140192
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 19:08:20 +0000 (UTC)
X-FDA: 85583441160.05.F0AF738
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	by imf06.hostedemail.com (Postfix) with ESMTP id 1C517180004
	for <linux-mm@kvack.org>; Fri, 25 Dec 2026 19:08:17 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ma5tcwKn;
	spf=pass (imf06.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798225698;
	b=cGigRXB3H3N4mkR8oviB3hVGW/QzmNnXxVuLESCnTrxyZWjNSunOY0a95cdNmyOweQxOMm
	kw0B6nZnKeKhpW4hFDNlBkw5VriAUDhKei+J2MaCZj8luJx33v56SPeS5xf1SVAU1Va1NV
	8k1KOAcHct6VmsdnDAO9b4xFOz04w+g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798225698;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aJBrfqX069I1In1r4y9MrYv9QbM7aaUDEPqJMm0Z2Qs=;
	b=V89mfMsO+sffcjBzWF3wAWNXTqxTpuC+nlcgCjXxkK4oAv/tlvQYZFBqKJxE7cr1rrxIZW
	mJFaBz9+EdgAL7tqz7y4jgUtQlGWp8oE51k+zWXMsJXUXl4D+GVvRtfNtY6ItPze3B0MjF
	bvY6l/6zi2lsdzlhj+NMxDeFUZHotlc=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=ma5tcwKn;
	spf=pass (imf06.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.45 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so33365005e9.1
        for <linux-mm@kvack.org>; Fri, 25 Dec 2026 11:08:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798225697; x=1798830497; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aJBrfqX069I1In1r4y9MrYv9QbM7aaUDEPqJMm0Z2Qs=;
        b=ma5tcwKnYmu6oRjyVdOgtoqidKyC/z9ycaj4qPVKYTE9rdOZ6KM3ecmD09GE9Sl3hw
         O2rS0/rz+0cSp2azA0wgN85eXi+LNEKkF/Y16pKzNO12uKJo7swHRKB/DlsvVo/1Cn6O
         8WJVThFg3JxtlAs3qC3+EqRvr7wVvjjFJ9nIs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798225697; x=1798830497;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aJBrfqX069I1In1r4y9MrYv9QbM7aaUDEPqJMm0Z2Qs=;
        b=Tma1q8N3x17S1NdIZfw9fRS6Dvg3dsV3QxdHhRDQhXMtTTHsTy+mMcbhTOVShjrv4y
         Z7ohziQj+65PoJUWvsPkerKejt1bKdHg7mxJLFB06Fr+0NsqVpE+G8K/dGOqjTAOJi6/
         BGZHC4TrNZWpnVdCna0BAVytn1CdlzaOHs+iDsbYM0GfQK150AQHLzs6MsV6TOAxp6ik
         PNeZTnUnK4NAV1OYZV3gFIl3weIIJBV6iC2yYW0jGxGqx246MQ4SXN1OKWOgJpq3XyBV
         R+rR/QdbBlo70iKXZpFCdR3LxCEln2bUT7iwp9wM5mxHPRnVhAvu4Ubo/gwcNnXzpIMk
         yVSQ==
X-Forwarded-Encrypted: i=1; AL+hErFhBX3cvsOghJX87PSufzbnN1+vfccSE8fbA1KTFPXcj8J34HprpLNwGjENK1yYMIil4oweDDUMbw==@kvack.org
X-Gm-Message-State: AB4q+uEfxxle5WPoG1Ka+7Loqb3stQ+U9hlXmlLwN5EWD5206rzPp1WI
	MoTUxZBEQW1jxQLs7TnOjd6x0tvchY7IjyepRLhn3gSxVZw4rvGSDucvBofSSi/v7QU=
X-Gm-Gg: AZFdTZd3LLSXu3pPjDw2b4ZEfrxP9pJdeQrQWcoySkUX+mj9BC2q59YsfrOAt8ACSvH
	ZDLMG33nKIVKahIF/IJoi8N53Gm0Xm5kFo6vjaVrE/Cb3t7RI4C9D/qWhhZQARxXT+ELLnoo//a
	ejpQ8ufWNPf4lCAVHttX6q37fEMagy3gHufFR7dFYufi1eXJldqzl1kuKGyPP99alhocPgb+apl
	kvAwj8Wg0pGdTkrjAT0qJZ0XNTp0T2VagzN6apwUae75wAtQVTMIU0UQreJIg1R0kIAHJAYUqtj
	LM2gbLuf2ogdfD2xeCkq3SEauTo61qmegelih4LljhMRAhuWH3PQGpsazwR7Ovkfnr/K2fPZYgl
	wkhM31xqCLwSgezIuV9aGtUbiuIZrgCoz7VJV39wN3dp7W3yTHDxJc1N05Gz1bXQQZjC/PfwvPa
	b/v9hl1SUaSZyPSoJHskLBLqmKx+DiFkjOSegEp8sHC1rW3rVQd3BOELes5Itcc44xrY0wKPcUs
	YANdA0ibtwVfU9Obm5tJ1rXmZs9PHEpSO7F4m+Tvddmd5daRPLuHBL3maBqoOsxKmqmDnnDRGw6
	8uUFKs5mKniXN/DgOKdfGZ9INVmLSvCDvLx8n12puT45aw014f2H7KCD2JWJCVeY1ZEmNG2fLqT
	xBxq2z4Tjt4oK5JdN7H31+OYgR7CUeI5j+RuH+UHddxLcpKZGtuASA+e+Xok/tbSKMxqdVLcj4M
	XArX1mfm+uCEXRzq+KHB4ckND9WHDLVT2KOEl1HZuFzOsjcyHxjyKNFhmrkh/kCH3uJLzfve5og
	vy4ZTcc
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr207356205e9.0.1798225696016;
        Fri, 25 Dec 2026 11:08:16 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm390163505e9.2.2026.12.25.11.08.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:08:15 -0800 (PST)
Date: Fri, 25 Dec 2026 19:08:13 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, arnd@arndb.de, bp@alien8.de,
	dave.hansen@linux.intel.com, david@kernel.org, mingo@redhat.com,
	pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org,
	x86@kernel.org, baoquan.he@linux.dev, catalin.marinas@arm.com,
	graf@amazon.com, hpa@zytor.com, liam@infradead.org,
	linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, liveupdate@lists.linux.dev, mhocko@suse.com,
	msalter@redhat.com, nivedita@alum.mit.edu, vbabka@kernel.org
Subject: Re: [PATCH v1 0/7] kho: fix vmalloc restore and harden early boot
Message-ID: <ay6_Hbr1HECRt3L2@chrisdown.name>
References: <20261224202839.438231-1-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224202839.438231-1-tatashin@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: 8yrkem6rhqgzqnbs6j3s8jo7x1uzwjp8
X-Rspam-User:
X-Rspamd-Queue-Id: 1C517180004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798225697-700932
X-HE-Meta: U2FsdGVkX1/sj70AxWm0Algarddy7r2hSAmyIHAKZ5tt9gaMhW42g6Dq8Kioai6e8NKgbgvzxDvVNuMbHfv7IzzKPNYCQsrtpzoltav92fQ+Ak3uhntfsIMBRwpZUM9zt61GK6lN9uNz6G1YuxivuV1m8mFLKWmUhACJr+S9Gfg9wuMjs/5MfNAPcRYfUUgBtXOhQFeLQR5k7cJm7oZ/mrooayF10cMsvykAc2aGrT5LDvKEAOURkEeaQ2/YqX4+n2CkE7Y32Tnfb7L5ZAev6KiPKWwIt2UdcUtHlazT/Vf5GMoK/FpweSc+GZQx0v+SzgWm50dhlP+QLQGRFB61leWBDaDg9hu6VuEF/nWq970h0o86Mcx1Mcbo6StrTgmF0acgViY1jr0gAeQWpHdeLvJCCtK6iYBvoh2f+DXzAZ+KQxzC5KlSFBuI86Euk6FVydOeChNRb85Fn8HlgC4KTHYfKCiAS413J/yq9EQ7BjIm4I6Q4NI7hdu25LmiAuH1oVleYKascdEyMiUoBWPwDUV0MDAUktwkF77be4n9mslWJVyTBNpuld2zt1QDMiwFBV0QDYVtXBSzMWjkOhvFOqR7Uq0PoS0TJcBSItapGYP0f0jQPI3UEIOcRpbtYdtJy7CJsI7GMtV+uFCNy3xEvNwpv14xAAAjRZIjfTiUPc8zbM3K2G0OCTrlwfJvH3OgNJBStDsVLXljofAuySWbWt7CAPZSgZJ2Hbfj3CxrV3gURxOeSz5VbkcW8eQSmJKpQ5rfZXd5E6e3rvywKeq/SjgNOO4tHYeE4E/noSBJk+SaY3tl4eLCHyYOx8pYdhIMZqzTreVg9BpUlaZ4f44jmJLr8erq10Ml7fAepU/52EH7H+OxzG7nRkSNGTsOneTDucjETuR9sxL0cWLhjW5XZuC8P00xfmjqyMQVAvHCl94QJRBy83dkz5itrU7aQwshkmBj0MGrW3q2DPDSWfZ
 IoqGFPkr
 WuixM1koUIvHyp+aLPisugCbBS7xmWekRrZrqEzTTIB05RhpP7C2/YeWmUB1TIyNhFqxP61wQOvH7APl3TB5Qtq6eTE7S6RPgzCWqq5NPmNPvJYUu3GQ5hEB/b+m0q4u8wFzzAgrNWzN0qiLmyP4RIQlqwMq50B0hhCEx8+VmDIHzP5Xx0OsiUO0BstZzNN592ae2VBCS6aW3TTFSelYpkZbHKitDBP8nCm8kJl9K00I1kkNN7RUr0tm24oiK8IpMdSYXw2kWNRAmhoAMeDsY+d1zDQtVFr8ZYYX3SrdR7aWSnreh6C6+e1Up8LIvOGVrSFgcVkrcFL9Eg3heIYbzmlxdvDr7rYmzewyDRS2Xq9C53RMtMgoC91vm4tnT5YSvxmlqaEteRYW3PXZh8Z7gtLR8Ki/ka21IB8VlSHl2cHsrM7oIn9i9ajo4JM5SWRJyacTIVVuOg+YGaiz6XP7h8tOulDIqwq97rgh0bKXOQlr7uGHZ9Op1OoLD105BMNtAL70vwfoePUL5K5eDjVGkSt8R8ZI+aPeF8v514FJlzhArrCzAxVzcwgUhy7IMJihr1/kG6z1GHOL/CPzh0iAZU/rsHpAI/oVTSCYtzHc84m+sBf4xKRm/GSS5/9/alZuG3N5FNnanfGTnF8gg+gKQ/JnbNOBKek5vtxTIq9dQrgUqA4x6+O06sjCbqZXargmnPKYHSV/8FO0FfSbWcaTR1tYKMXQHUcw0ePFz
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pasha,

Looks cracking, thank you. And I like how you preemptively labelled it v1
as if suggesting more versions are inevitable :-P

I have one comment on patch 3.

For patches 1, 2 and 4-7:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Happy holidays,

Chris

