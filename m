Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93CA9606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 09:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FwP2p7HB
Received: by kanga.kvack.org (Postfix)
	id 8FB0C6B05B1; Mon, 21 Dec 2026 04:48:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8D25F6B05B4; Mon, 21 Dec 2026 04:48:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7E77E6B05B5; Mon, 21 Dec 2026 04:48:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 54F686B05B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 04:48:57 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id B6AFF14140B
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:48:56 +0000 (UTC)
X-FDA: 85567516272.09.26CE7EE
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	by imf01.hostedemail.com (Postfix) with ESMTP id CB7E94000D
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:48:54 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FwP2p7HB;
	spf=pass (imf01.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797846534;
	b=TbNfCVui24ZgVnNsfHU63htI0/O3xCUE6SLl1x/F9m7iON2Qifmai811vHzpoC5OWc4eLC
	YhUCa+jbHy4ox1RbbpECoqyZJTxzaGNWHaGHQfByBAWFbg92RxCODDY0IMMaMUfRjepzhz
	UjjqjkzsJ1NfxoX6z1AFiYBSFLdWHz0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797846534;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=a5Hi0nQjq9vVd4v/gsYsa8r/XIPQHj0tPEMe2zhMRH8=;
	b=D0mysGUx6dHXPeB8B/6OunIlQqjNtpCbX7BJQLjm9gYGp0CDjX+psHU1RTWYxjmjw8m4j6
	KofTMaTS/aI3Rp94aLy7a2utQW5P10wWuus5D0zREvLzLk32+pjLFDr8+3lO24l+5pFOhB
	eDvyF/KNFdw00vQ+gZm7o9Ns0t0RiOs=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FwP2p7HB;
	spf=pass (imf01.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.42 as permitted sender) smtp.mailfrom=azpijr@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1793485f8f.3
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846533; x=1798451333; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a5Hi0nQjq9vVd4v/gsYsa8r/XIPQHj0tPEMe2zhMRH8=;
        b=FwP2p7HBQUQF1BrRLLw5LMKUW2vCHxvyMBm/Ugs1MP7KHm2MAnfFpFR8FC5dy+ne+Z
         2MMH2X58gbCAzQGlLE48gO5xz6FLSfCIA5IP5L1vv79WYMxtyMWbL3nR8G/l4DtrZIJ4
         dFQ4xyDAxcujyCx0Im1zF6f62UgGoV80LrkY27rNHzikKeY3uC08FftkNHGMOE+1HDp4
         ka11IfTg1XAQ/7JYzaAM89MzJd/js6mq9P/4TyoqYo3++QtpRRA9dG7dlFuN8bH57lWd
         KWjG4Utmg7pDymCamxfVquPWFWkGA50yA6Eb5+W2pXJQ+E/CK6lZopbHU4l9hpQOV8Pn
         /lOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846533; x=1798451333;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a5Hi0nQjq9vVd4v/gsYsa8r/XIPQHj0tPEMe2zhMRH8=;
        b=SiSMlmVTYa8xcKODe5Vhj7MgQDMMf9QYHaEWyf6ZXyRvfRF/D2baZJFzjnVemgfeQ4
         s4FwSTz6E0LzIKZPiR1y/EmEsq2S0FO6N0hZlnOCmgfNBZBQqFixyDa2tPRfQDEK/G2E
         sOUwGBXNjlSSIM/iF2a67FO3i5VPh3hilfSM2gox17RPjrRTfpeAXT+O4gNGl3LJJUdU
         5P0aU8WGFEwmOI94uf7EecBtp5YOyITLyDCXYUL4rMo6McABOgS5P4mqfFvLqySqz0NU
         pYrufYKossEGeRvHID/lbFdkPR5Lb4v0Orp98f5E+XKa69nRrBSVT7W0Ol/Jv3NrGpr8
         wJMg==
X-Forwarded-Encrypted: i=1; AL+hErF97DegJyrkOGRGyLp9PIUikYWGTyr7rItQFu8l11LjWuLwSsNGrKz99qqfNqn1MIe6kw8oV2p8hA==@kvack.org
X-Gm-Message-State: AB4q+uH7eeo4GoofTGlGdqYnzWS8eWczUbuA40jINMUNVf8UQ5XV9Ro8
	T83f0PQONpXF01WBp9L05FNE9d2bzeCnSAGgp9x7Smsk3hDkq6GjoBi3
X-Gm-Gg: AZFdTZcEzAj3C57zF/UQCsqfXfR1S0GZgE+wPw7QXQj/vg7zzS/L4GmCbZOSRMeAThA
	bJ1kMbOlpMa0WEbO/GuHopW2NJDHWDeiEyg3IAmWz7mGOG3cV3Ep84UcLH1MlqeuQ0lK3vzYAJq
	2OlTKvN1VZHiGw8gJSRhuUlGC4MveLl4rupdVRbtXnUQ9+A54yiHFNbBQJznfKXD7F8ZHwcRx5/
	AzJTvyudKqXSfWIdpSmELlqAMmrZP3fbHSiBIyISq/jSxNXO0N+4IqhRKb8wfwZ2NaemRpfWyE2
	qrp4kZ2NbfHZsw8x1T3ntYb/spXB9G1tq5DA7HYE2Qkn4oxaC2BZ/B8CRtDoOgrWnJzROVkMo0X
	EXsKz3on2f3mZsgFE9Cv40qwRACFJBSS3yIfwutzp05A1h9Z6KxJGDp9BvDFxiTUrI7WorPUGvJ
	HiBBBhx2+4SncbwuLtVAZl6FcMJTfYpr0KH7Xfw56+er1AtmODkjM8Mx4VeiwoMq+al6xEoKj22
	rrfkDbruabvsXNh7Lvtm15TvfVoRrQ7pg7j/KucxrQFbcUEq+l9HDrotzZsT9kLtnszagQrIqh1
	UxrkOrJlXI012COr/ILF0/pZHWJ39DUtwwBb6Ocky765/Z+kXoT+ahFDH+azm4cOW4aPcF1YVyu
	+VOs=
X-Received: by 2002:a05:6000:2f86:b0:4ef:dba9:fb42 with SMTP id ffacd0b85a97d-4efdba9fb7dmr3036640f8f.34.1797846532816;
        Mon, 21 Dec 2026 01:48:52 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460ecsm16264691f8f.14.2026.12.21.01.48.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:48:52 -0800 (PST)
Message-ID: <e7c39bd3-5a5e-405a-a6a7-b9cb86a41beb@gmail.com>
Date: Mon, 21 Dec 2026 10:48:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/slub: split slab kobject init and add
To: Fedor Pchelkin <pchelkin@ispras.ru>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 lvc-project@linuxtesting.org, code-raven@ispras.ru
References: <20261220095705.9377-1-pchelkin@ispras.ru>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261220095705.9377-1-pchelkin@ispras.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: CB7E94000D
X-Rspamd-Server: rspam03
X-Stat-Signature: m9ibqwxm9scs9kinmrh9ajbrahzpuop1
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797846534-380911
X-HE-Meta: U2FsdGVkX19nflT9uAbrba4ZnWCY6t+pRvpGOs/woXKrFKGVEBj0Hnra9zkJ4WFbSV6g2xPxVe90FPTQ3VVUgCIo9/3IPZYb5MqabAKywOyBP+ZrRViGVG2HBU9IXpDaUMuWoBvJwgfC8a7OXSqYrIvZTJcS7O5xkv1kE4XdvliMR7qwL/IGDr2/hYWWH1UwvSBDVPgnv0jLT7PPmWRKqDRz+N7BJJAEe8+tinagy9gio2b2BSk3KzFKs1hMUWFuoOxXF2G/jLTEdsRHWSJVfXUOV9WOHbXR5c/kpKsK5P2GSQ6GpFuuZtTUrVerPU9PCNsAQ9J8Q6ZkhzBZgQxWhB6ftQDILtqi9oBGt27NdlUrN5i/SPEBFmvcJ9g2gfv4PMMSFeJgiTMTHvrKYMBR1je3Dfi8+UWB0K2SRqiJuaVGPA0SyHfE/kjzJTETBNsq7wnU9fC0kKym1v3DlVK4tuSh9AlGa03y3vpb9yxFPcPA+812Ku03TNr7ULqBQQCZJx2zKcCX+RRKaT+TCjG1mOhkrtGz6noLj9UxVLuSfWSDxQH1KwDNyMsGSq9SUs3/0aYAnuykZcq1Tr54fHntCFqTb7i8D+Peiw3cnsx353GfleLeR4+YSfgG89D3N6BIu+ZLT6ZlvOLfP3Sfm/h83/517eK+dRYXQg7z8DLxs65fep63w8/HpGbMiKzm9jTqL7bmIO3bbaGlHLGlsMV3AunXHb5DwITFPqR5tYmwG+63+dDqH1Q9IjfHYKwLwois4fEu3H/x38B+MWYmepV9Gj2PKQSZropv3eJsQec1kZMSPQRh0iTzmqnYHlEErXHbzPp62b9SXGXfRr2JKy5KXRuznVNVx+XwFK7BBoRyAceiZDryn8V+KPlvOT6TBc3FuAXClucATmJQrjzR7pR6HYYQ13PzWhF1+lPxr1X8GN4CZucn7+2LoI5dPWmBKShbmqibq4D7u4ze0B/yRCZ
 Nld5bTaE
 hddlausQRxEVsliwuo6oYHKmMLj63sT/WQaVtNgJv4meQlaDOmYafjiNyEeyOGEdUOkdmELRmFncV7/81aaXVV1MtZ2/z7IWX9kXD2HlCLSXcvUsJsTFuTKTbbsNQ2pKpQbZ1S/jvZ9MlEeTPdZBcv9NJsErR1S0pvMqQYtxqJoYk4OVXqA+/V7dtgwVKvSMM4I3cFHdCZJzZo+0L8gwxFEwDM613C/5EcfFtNNzkI+Jm1EayEbKwCg4c/R7IKk7ziIPIhOYSt/c0DTewjtf5Co18LKdJ9yeJsz5k53wN+k5YAhhZ4wC7cpalLVvQQpQOHUTxymphZ19REEbWwVblB2wAblmvA358F2JyTvR7/ihxTJu+8sOWeMBrIhCmSxpiCwaMALk53dh975f0qRhdB1c8yeJy1blVb75nhEu1rrShagoBdxrxJXeNbeaQSvhPxzQqNZsuIWsnuCYwN1GSHQytIX+CJoL3AlFpMoC1+bO/9K0eOWjQDjqZbP5SuEny+UEz/WEXAKUamSCtWeLeD6pYUskrCj/thICEODI150s/ACJQjpzeOuk3o8f4uPUPUkZC4fP66DtfbFH6sipyagc4NhsxM0LdWEbEMVQTgkvp8xBs9zGxlvvfoRQ4TI4ldPLDgsPGO/57skIRDu6UNu0nS8trJB2Vwg1W8dYaRyu8iAIR5gKZ8O2anZ1b846arydbIE7IzxPN0bvqb40cpCll4h/yXT12g6QYaOxacVxvxwor6+XKU1u8pZ8od7YbveBp85gJa098z2dCjnPRlljSSV+Op64sU/BeECUEfh8XjryxejAFj/40reN7+U9PRnpIvN8f5YjJ+vk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 10:57 AM, Fedor Pchelkin wrote:
> If create_unique_id() fails, sysfs_slab_add() returns without performing
> initialization of the slab kobject.  Since sysfs registration is not
> fatal, later kobject_put() can access the uninit kobject and WARN when the
> cache is being destroyed.
> 
> Found by Linux Verification Center (linuxtesting.org) with CodeRaven patch
> review tool.
> 
> Fixes: 2420baa8e046 ("mm/slab: Allow cache creation to proceed even if sysfs registration fails")
> Signed-off-by: Fedor Pchelkin <pchelkin@ispras.ru>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

