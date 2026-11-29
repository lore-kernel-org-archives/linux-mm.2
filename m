Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5729606A329
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 05:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=lh/FFePn
Received: by kanga.kvack.org (Postfix)
	id C3B366B05B1; Sun, 29 Nov 2026 00:21:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BEBB96B05B2; Sun, 29 Nov 2026 00:21:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id ADAC16B05B3; Sun, 29 Nov 2026 00:21:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 71B6E6B05B1
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:21:13 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D3BD740777
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:21:12 +0000 (UTC)
X-FDA: 85487007984.01.1CF66E5
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	by imf12.hostedemail.com (Postfix) with ESMTP id EF9C740004
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 05:21:10 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="lh/FFePn";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.173 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795929671;
	b=6WVwwmBy+uuN6ILdvP22e00MHa9y45o8Wn3+JP3TawIEaS6ySBAcsJMXT9nvJk4JsqBTY6
	AfLJV3WSM6RbEgC4F1de8GgEda7eddYYXo6OO1VOLj7L5GGP1egu8h/8n4ifRFox/4l7jR
	FjEwRA82b7v++ePnBqYRzEJpujnEQhs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795929671;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nZu8+QY3dIRf0k0EukvrFUJ2f/GtiKLg8W6LKYkcntU=;
	b=inNOsSNOz3AqK6+33wcZVWuuFClKd88qH5C+nexgKJH/7o/kDC20rEQiTMhtxKtVX35UBO
	sXDtuMJE2DFpvINWckQkz/LnHR9iRqpdstfo7ux+exLDfd7wA3YnXZyMwZ1S/HlaAIoyHf
	qLHYkCKlG7bjG6tRK2a7r4eud/WeG/o=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b="lh/FFePn";
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf12.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.173 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4cc793704so73981907b3.2
        for <linux-mm@kvack.org>; Sat, 28 Nov 2026 21:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795929670; x=1796534470; darn=kvack.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nZu8+QY3dIRf0k0EukvrFUJ2f/GtiKLg8W6LKYkcntU=;
        b=lh/FFePnS6eY0S5jaCGn/5hS1cIdIeOncWfg0mqFYW1qY5adu1GwqFYtaK2fdRinM1
         t0WF2R8Uqbh4XxAVPDkQzs1FrlCZIauai7RddlCSAIxmUz8UErxOc5hMaHSkd4sLCJs6
         xNZ3HdaBpR0Ft6LxA4PYznkyV/CncMG7Ql0jw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929670; x=1796534470;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nZu8+QY3dIRf0k0EukvrFUJ2f/GtiKLg8W6LKYkcntU=;
        b=zW1u/wJeTFwQazVGt2U4jDheXR8WlYfjTAjojixJQAUCKscQXZ6/kIHKPEE6mzC+qy
         gBWVc9SVvFyLhE+HfAxvMQIhIBvEWsyUo50fqY1nEySqjU8ttDZE/mzXMG/doOo1S5Nb
         XI70HL1XdJyYPdjsRxLHoeRqKvFcA/1ol/sFppMixLBn8PinXQh+20YUho7S3yLaiYH+
         Lq9/VkdXkiIdaAkGx3/BrjX7a96LmPVnIFuQ8c9+Sa9VBE3HuhBI6jp1onrIwfz5qp5a
         YCSOU0pgZunNRM84kPgLyy+BEGmtLe4oU8thchh9I0CPz5NahPaYkjjbPP4x87o24iqa
         uHjg==
X-Forwarded-Encrypted: i=1; AL+hErFsbe3oI9cjb3rLh9JmO31PQRSN/PulHd4nHzhfAl6leOM0+6sss48ODu4dJccuSrhll1//4udrrg==@kvack.org
X-Gm-Message-State: APuU4Z+wZ81tth8UN+Dq6dIfHutwzumRw2FerBOCKejnoJh1OlDejLnQ
	QAI8cQC3zBRi/KNB0tDguMEUOxkytzeWmVa1L0IeJvF9lzIJ3+ibZ50LsAyKq1wZUDk=
X-Gm-Gg: AZFdTZe+ZYiCOsEbfqGQBnmgjxPfzqhqp/aHTS3pvizq6aB+DVzXj2dqcv0/RPYQs8N
	JFUv+9Q+Aufapv3U2Bjun9GbYjDsIvLGTDkKZhUB5unQvrMC8fDpkWrfh7tcbCSsysMnkov3U6U
	RZMoxjFBE+wDPdyBVhGYZYzTERVjRXcVyzzub6F47iVAxot4mp6XnWKvDdb2Z9x1sERBmonuWz2
	Ea846ixXF+ZC0qwYmDSaZCiNUVKD8sHuANYgEFWJ9p3XZtKeQx6l4EEsECZyLEik0ZYro480N2C
	0mdxjDIVoJ1EOK0l5FMX71+rLwqkzGr5LS5ssU18Gck/7czOk9URmRCj+59JCDjvzB4WA3fVSB+
	9HudNiiu8o8x1s3Xh+JF2JCQULp0MD2gWR11varwqPp3DfCBeU/MZhfjrGlHaPCNzPsvtorH74w
	h5Ah+5Sfec8aalkpmTPS4drML5wICYoukvp8wLhVXGY6FkrUhaZV1pO1zRSFJHCpD8foXDAW5Iu
	sIGOJGioKgQMMG6AtjIFrPjgl8mMNB2/azAFP0UkN96rvrdvuW+TWqlhB0GZn11GlRTzL1IkDve
	mJtgjzd3dG7Zhx1+6VpBcv0ADK983idzmL3WnRmWZ6kXOnAQtDiQdd2sfY26lgiO549uSrULUT1
	CAjeL3mNTu6yXEqU/zKSZTgDuFduafMmRIknmTYDn38UX9yYEDrhVIK2tVpG/pHpDU/joY/Ju9A
	At8WuIELwoXy8vza18NRFEv7l4GYu2PUBDV/qS+IdjCPFy2pos44m7hLrEbTxYSrQbpYvhwY3iE
	A8CDcIGB3VUXWjR0HBytxE=
X-Received: by 2002:a05:690e:4503:10b0:67d:a0e0:1c8 with SMTP id 956f58d0204a3-67df4425b61mr7314888d50.40.1795929670176;
        Sat, 28 Nov 2026 21:21:10 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33a1cddsm13609703d50.18.2026.11.28.21.21.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:21:09 -0800 (PST)
Date: Sat, 28 Nov 2026 21:21:06 -0800
From: Chris Down <chris@chrisdown.name>
To: Marco Elver <elver@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>, Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>, Kees Cook <kees@kernel.org>,
	GONG Ruiqi <gongruiqi@huaweicloud.com>, Jonathan Corbet <corbet@lwn.net>,
	linux-mm@kvack.org, linux-hardening@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 0/6] mm/slab: Support selecting slab hardening features
	at boot
In-Reply-To: <CANpmjNP0cWB_670hYj7p+Dd=do1qEu4XHeW+c7sTv-MXi0UBTg@mail.gmail.com>
References: <cover.1794506262.git.chris@chrisdown.name>
	<CANpmjNP0cWB_670hYj7p+Dd=do1qEu4XHeW+c7sTv-MXi0UBTg@mail.gmail.com>
Message-ID: <awu2Qux1XD5TsFp_@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: EF9C740004
X-Stat-Signature: egqboqoncta3s87czsu8ffd97cinkhps
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1795929670-441632
X-HE-Meta: U2FsdGVkX1/AY6tD8idUbRPs6v57TRqQltT9JfGc+b/e42a9LcztejtIeOOQ1h/klo5nd1l5G+h0EyThthB0kJai1qA0TInfwvq6otQnpnyj7jS3iNC9DNCMqO06jsuhaBk1tnmwGjlO/QBR6t2PGTHYWgh3tkyindRrXrh82pVLIQn1QUlMkDIekaqBnI3Py+N7vTPOf7aKWjZanCc0I4SW2FkACkAr3/Pb8EiFyGKe/0zZ8HssIBXvr7zJsdCVexC2BQiHRcXVlH/npPJaLNCSpbsdJZGz10S7S7djVkf7vRwGP5AeBdK9tg5RVIf+l13ZjjLZ47r27LU9NQ77vazEvf5gig9uNERn2YWa3XBVzPIhKJJE0F43+gMfjzDVH3ZLbbpmt8RMecayvc/TV6reuEnhHrRa/aDIu7EcD6XTMDepnKJglLRxnuQFAlDGW4idN1Dj0DMLOZKWlLA0w2lanNPEEj0NobhKbUJZIqKxDWr8CjmAr8u904kwYHTt0C24IiaXR6xrjoBuITtV/1exp2X7HqGrNcw3j9N3LK2S18b1xXOxcLhJzSKEhIfyVrWtqp3UXRJB0MtYltnR9RSLcQ4nFjjfTwulGa1JfkYuIi/zjARJ1guyPMMi2Y9AHAj12UtbouskMkLinF39Kk4TJdwySasHycIpRs93vxIhCftjwln1VkA8w0NBClnxWLywgMWH7JEmRrOH7uPvmRTZlLNGtkNaoSnmk3h/yWi9daoofd1WbCQxehFZTgMoLfUMRTOxeLdYejmNhibXCPjSYrLY6rYCYbBAbWqUTpeEJF4hhZ7ei2vl+SJlan1PuFFWV1KvFw2/e3bEPpT8azklb7l59xe7gbQRy+lzmnB2q7BQ2NRWYaDvs6LmOciNX5RpP28D9kZ5ILkibMzQ+u5HpEISEB4hQNZ5CA1YyyZAuVJdY7hL2mpPR0rudv698abWUQ6/tB+/HPFDncB
 p1cvUN63
 PHIFLksYHYlagEp8YS4EIYrwafpqYcWr358yEw/VIaf0mSSM4o2P7iFISHvSmYaZe72hTHGHdZwopVBglABZ0o8lNDVfWfxLsf6543MtJdiRjwlxnvCXvwYiqYA6itG6/q0+hGOPjQ6JEHkcfsu59xOXzuzjVRC8b0BB/3RYs4ELqVhGyf9B2+baY9cbmg0d3OardslYi2nJyBwYQHZoYuC4WufvveS2m6XmNuu/EWajQMzBkt3L8cuMD0jG7HLIXU+KuynHp02dUVL8/YBNRZI8RT5PK+WTQUxkDrDtyWf0cOPzRPpFgkDVaXRhnt98x4WPZ1y9/stoqeqiIoXT+BRaU1SlMCfOpsCmzYJYjzJi0FF+kVvY60dIeEPZyBA03jn7Pa0Qb+CgHE4RZeXKKTRPeKu5qQWDoUexqx9rNBeWlMkXxzhWrPfXMGxU2qdCRKpnZThzngS6QX1PDx8VARTUKYneyJt61RIxOxYQf0iEWhgxIxLhnzJgCHgK+nXOOrAfJ7CzFP8IJNrAzA/C8J6LpPZutuDaH1Ejp4t3zEFgzgpxBLib/GfzwJhkB+ROc1mGIBotvopUMNwdYdspIpe9VCzD81gmYfzOoZevgQ0Z6HfdrIa3rVRTeSQX/kKAWO9Qol84B1QzDtXg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Marco,

Marco Elver writes:
>One thing that users may want is an "all off" option, similar to
>mitigations=off, should they wish to get max performance back with a
>single option. So you could consider slab_hardening=off. But at that
>point it may be more consistent to drop slab_buckets= and
>kmalloc_partition= in favor of arguments to slab_hardening=, such as
>slab_hardening=nobuckets,partition. This would mirror mitigations=,
>and should cater to the usecase of slab_hardening=off to get max
>performance with a single option.

That makes sense. In that case, in v4, I will have slab_buckets= and
kmalloc_partition= go away, and slab_hardening= will take "on", "off", and
[no]buckets and [no]partition as a comma separated list.

>But I would not add options such as 'light', 'full'.

Agreed.

Thanks!

Chris

