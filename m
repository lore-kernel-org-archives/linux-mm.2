Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5EB2606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 08:51:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQb8OIhP
Received: by kanga.kvack.org (Postfix)
	id 494086B05B1; Tue,  8 Dec 2026 03:51:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 41DF96B05B2; Tue,  8 Dec 2026 03:51:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 30C806B05B3; Tue,  8 Dec 2026 03:51:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 03A9C6B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 03:51:32 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 795651A0AED
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:51:32 +0000 (UTC)
X-FDA: 85520197224.14.846BB80
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	by imf08.hostedemail.com (Postfix) with ESMTP id 7F62816000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:51:30 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hQb8OIhP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796719890;
	b=NcFTx4eakpa/WNHfZGEUqWc1NmFNtGS6nMeB24BeIwMi2XKP7Fne4LDh9thKiLwXi98jcs
	gD2Hx0Cnb6xmJYV5Jzz6WM0hJyBrKIPrjloWabiyBeV7a/5DDu8YJ6vE4QDNu2Ce8KLWIe
	kSr+Thw/9hn8LS5VfsFWq7tLIjX3zo0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796719890;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xg4cm14Widn3npsPC/KD6bKbV2hQborBI1+rCfyGFy0=;
	b=GgnzyRGmOHswUOQ/bg29h+Rzf3o8tB7ZA17QLGL/Zq7Q/jBiCeo7A5yKGaPiypZ/c7BVSS
	8Bdtqa56KCD9ydQP2R5+nmYIyg/PWR4+g7/IlM0x5WhZAqJf6xRbt1hGC3kMCgl1C3xTaM
	4J+lUl0UEoAUQP49gJe9GN+qVT1PLso=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hQb8OIhP;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf08.hostedemail.com: domain of azpijr@gmail.com designates 209.85.221.50 as permitted sender) smtp.mailfrom=azpijr@gmail.com
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3478553f8f.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 00:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796719889; x=1797324689; darn=kvack.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xg4cm14Widn3npsPC/KD6bKbV2hQborBI1+rCfyGFy0=;
        b=hQb8OIhPVhgNIR7F20mXxoeE49y4ZpkqcDhIrSm3L49kjFzVf+fSgxNbX1IhWRkR1v
         2Xkcmq4sfa9pnhf+1BDQZ3ewsr7/WKdbwXUSY7K/CqAUjYmFqOlCscBmHcD4yTaoY88F
         voO93OZEeoszWz8WvIfVdnImxx2R+cY8Id4pob9laWTx+kpcBeczlNg2jPAvpVFgtCTG
         X+vgwOFepYfZxD2geKyV/i2H9SEYU+um01PR5fR/x1dV2SkaVhPrH5VknXevtECCKJup
         N3d9aQjXTHO3WETjPvlmB/NSCMCIeAkMuxjAEFpRya1pVgX1v0LC6UIhX7Mnf5bp6e+e
         Ao5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719889; x=1797324689;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xg4cm14Widn3npsPC/KD6bKbV2hQborBI1+rCfyGFy0=;
        b=Syiv0wlDWJRk9vEPXgR5pcKajz9l2/3gP1R2e1BwsWqscvuMilcHcJV+X/SFZ4y6Y6
         tPmfT4Szan/K7uK9/N1HzMw/Z1SSAubVXiulhP4eS74YKp0CQ/yUb8zpOGQwos9a39U3
         fA0oRc6GZ0ZRWCi+CJxIy7vfMvolLd+DTz0YIxAx1L+bYW6s902JS27prwSSutqP/Fop
         Y7zjD/GbGlZHm+H9IW7wIiIHzHMXicb4FYHGNWqpjw54JQl1SdDCmAhyshMJ0GSclLH1
         dD4ANuGwlh1q6AfQk+V4o0lOvn3hX4QiH74X22QDeJhdp4J2Pxnyj2JJG4rQHl40z+Sg
         QJ7w==
X-Forwarded-Encrypted: i=1; AL+hErE7kppLsLURwhtpKeaJ+q4xzs8k1nBhZdPYWJkf4rRXRM7iJiLp0uoHyxeESGwUKv3nAFz2721Uig==@kvack.org
X-Gm-Message-State: AB4q+uGtkatUMlOEwWlGetnhz5uDNPj24dSCTT7TKfSwXmjmqXHWeB1G
	WGcGL/IeQbKw+197IEoFliT9wtyO9GyT0U9XLEFizuLcjHuudJK89QPZF2Cuoyeq
X-Gm-Gg: AZFdTZdSdjheb3BkiwLtBc6Sb9voVoAOXeV5YQ1CId+zrR40xNgygZQ9NzafcDHJeax
	fMJZmtNCM6p0mBvwKVyQoJ8rCGqWtoyeF/eidZb4cmcdPDVGXcaFLySWyumTlyD4jTaCHxStW8n
	Fnmq8n08c3Q6MaBkbgabGPqAyizoyiFAqLctcbdiyZcpJNkFtdzpc0guP3P5sDtPgdDLoO7zMYO
	Xlo38mLG+m7Hdyj/RS3tQPIou1n4IdV9it8sS61pKx/9acVK8sPGsaf+FsI7Y3tgm02u6sE9aK8
	AmXfajGxXzeCAa74PvY6xEjE57AIDibpCbviEXGdbVjoO4Y6HIouWJ9FI0bY5Rk0DjjeD/KY07p
	s8jT5WJ9gvMh+rpRPoTNImdAzvk5H3u8iBOshYzEpGtngQXzFfUZKkx90mkUyEId7PDoYbuZYXr
	fdF0UVakWJLcUeCS/Etfxf3DS4Rqqi0Th/laNPUxu7luHA3fN5juBd2KqhpTicJpQtV487+2Ms6
	7kTv8fnjuE7Q1AcoY3JhdsFYvHx+Lz7yjIkBUgsE0dBEBlYt5Exv5pEoHDl+sePVZrWXeZg27ky
	2q6pM8y8DRCw4yCLS8MaXfeu9NToONghdTc563PvDyyKi/QjZzUetuo=
X-Received: by 2002:adf:f348:0:b0:4a7:1fca:e548 with SMTP id ffacd0b85a97d-4d1ead4fa67mr21658993f8f.39.1796719889181;
        Tue, 08 Dec 2026 00:51:29 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4def4e64ad8sm1177454f8f.4.2026.12.08.00.51.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:51:28 -0800 (PST)
Message-ID: <ca7af38f-6c0c-40c2-80cd-3f44fb8a239b@gmail.com>
Date: Tue, 8 Dec 2026 09:51:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/4] mm/vmemmap-optimization: track optimization state
 in shared vmemmap pages
To: Muchun Song <songmuchun@bytedance.com>, Oscar Salvador
 <osalvador@suse.de>, David Hildenbrand <david@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Muchun Song <muchun.song@linux.dev>, "Liam R . Howlett"
 <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org,
 Juergen Gross <jgross@suse.com>, Stefano Stabellini
 <sstabellini@kernel.org>,
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
 xen-devel@lists.xenproject.org
References: <20261208034431.2106799-1-songmuchun@bytedance.com>
 <20261208034431.2106799-4-songmuchun@bytedance.com>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261208034431.2106799-4-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 7F62816000F
X-Stat-Signature: 8d5xnrd9zripwgm9oxgyu4oybk4xk3gs
X-Rspam-User:
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796719890-880462
X-HE-Meta: U2FsdGVkX19mueW8jUydeDm42a1iDgeJwOnFkiy2fR0uySQNU7nj3xDw9Zz/1xGZ8bDKHEHE3noQSPCzQQWFsochXypld95oYqWMWH2rE5y7/YbTRGz/q54SRXNsSabmwVc/IHhj+NCIj5dy7gVRYc5no/gfM2N7KSK8iqzNpCQ2G5TcVaDvPHr0yNWUGlDnrJg++QJzNS734c2iJWpmmetlUqS9o+5YGJbww9RuzstYrGiNWuUGTMuOTwBWUFEnC8GWurdUgSiWyPS+BFXuQqCUg5zaLuAMltyHwuQTtbcJU/dZkjhrdKBOV6EYjlnUpaPvMA8GPpofBvvwAaHkbqvGW2m9w7d/VZAtr0xYlZkm1lfKIkofYfWrhDuAZ/AUyyo2AQK5uKSzmupKpibiogu7YBACQRzOiB86F4/IomMzGAAaFB1E1uPcmROgAfvHqlF3zwQBZiXGR5wFsl5nB208pPkm3GraZrMkVIxQGSJZUdSbg3MUkZHbs/wIBCQjthg/DaqS1CMndt2pDKLyXuVT3LDmjbEOMK4d4tpbOE8QCuXuAUV+6lLEAtmIV9BxZHYUa0SL/w87FA+pPB5uxHbZ6zYv0puG7nRJ3R0Umo65HW/aA9s65KKheY1vqDj8N6Sah54coUXOj4SHEd5tZyb8uYAVbbxVmMlgT3iZsczaiynOWVOEqvHKaWN+zoBdGFXD0tz7GvYJWHc+hJD+oR6GSgOkFF6F1o6yxNItetT0ca9hfmNovONWH6prRXVtkwWYNiWAyj0o3v0/pL6jJUXRnnLPHjr6EUKbqYvdeg6YZMZtP6sxlCGQNhHB8DTT1g2Y6bGZdKIUO92xq6uJuioicqtacQGYYPS8UmWmU31dhvzdUliPFovRdJXoVMpjHe4+9Lr+xpJDoElDR7RXfTw+2g48BYKWfzTCCgcYjXROe2iAUQLJUNdxRHNPd3mrApK/NYHniNvhs7TIk2T
 utZlo2mb
 5/65T3S+l3jzZccUaR6po4jdQh5EHJmg7gk8Qj/tqJGuVQVPGll8i6Qim0nmRYnvcRHp7x2u3r2boxBDmGlMphykc6TA08tEwJruIDskp6NblE3CGD+L/G7lYWJx5x4iPWOCEZkXEtzKP3HLAnfu8q9WN9qvV2mz2RnCVoC4MfyLC2qvLy5B0RlQGV5AWRC4aMizhJP2lBUK7y31D051Scq/DftX2BtGl1hC90ba/9Evlq+xtPx1+15cpNnAX3fkprrkjGlhKDPIIPGqfZJ7OR9iOPBv3TVoWi+62hvQSqNQqxe4In4af/QVGWS4jr6dcD5jALBJegAvwQdImXoqzMZZLp9MVImaW4+dXvrY1NFD211wujn5R6+DG2cwNsKLrQdyv1JrozXN/NLaNCZbQ0ic+4TY11f8rty8ulkz//r0wSMPyjvmkorPRbk0k4tKOuzqzHfVd5KpFEevn6w387PkZ19KfA3Z3sRWlgE/L/dx3Gybwb6OQI8V4b8qoupT540iidCARKmfwczl98Hea73AaVTsHZ2wJFC0gDf0M4RFNiwju7DPuR9C9adPR41g/cGJAZJNsJalU8S2G21+tMo3amDJeK4C5qMeUe9mpGpsfOf1NweoL5hVyRHwmhnWs2laoeldtf6N0zM5hAHk/TWXVFWcafLaUUBmo7MP3ip+MOaw/Z8CbMkPikuQTjQXkwzRi6mUOilbXPGc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 4:44 AM, Muchun Song wrote:
> Updating HPG_vmemmap_optimized in __hugetlb_vmemmap_optimize_folio()
> is subtle and counterintuitive.  The flag cannot simply be set after
> optimization succeeds.  When TLB flushing is deferred, accesses can
> continue using the old head page after remapping.  The flag must
> therefore be set before remapping so that it is copied to the
> replacement head page, then cleared if optimization fails.  This
> couples the flag update to vmemmap remapping and TLB behavior.
> 
> A separate state transfer is required in gather_bootmem_prealloc_node(),
> which derives the optimization state from section metadata and copies it
> into HPG_vmemmap_optimized before the section state is cleared.  This
> extra action is needed only to keep the two representations synchronized.
> 
> Reuse PG_owner_priv_1 in the first struct page slot of each shared
> backing page to record the optimization state, and provide
> folio_test_vmemmap_optimized() as the common query.  This lets consumers
> determine the state from the folio's vmemmap instead of maintaining and
> transferring a separate copy.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a

