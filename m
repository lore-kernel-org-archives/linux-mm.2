Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 779B0606A33F
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 19:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hts5IT6j
Received: by kanga.kvack.org (Postfix)
	id 73D956B05B2; Mon, 21 Dec 2026 14:56:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 715726B05B5; Mon, 21 Dec 2026 14:56:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5DDC76B05B6; Mon, 21 Dec 2026 14:56:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 35DD56B05B2
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:56:20 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7A4F4141732
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 19:56:19 +0000 (UTC)
X-FDA: 85569046878.01.E12EE7B
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	by imf20.hostedemail.com (Postfix) with ESMTP id 9053C1C0015
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 19:56:17 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=hts5IT6j;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf20.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797882977;
	b=Sxv4uM7J5Hul7RYw/JI7YmSwJez8dB2kZgjG77pwjuBboDdPUNBZHqgv9g3kIL6FjzGGEq
	/5VLg3aJORN2LITQEtxEHuBkPWZZdshDX6xqCUT9AupmYdWhdTIO7TnZjC4Hlrs+Yqp5qI
	DSqcMpq+EIi4U49vUs88Xgb7nirF8dQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797882977;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=41yWsboOCuZOJ1XAy2lDRlbsg2yB9uLu2c5qgw+BCDI=;
	b=seZT6D1BE4t8Osusm6gD3ZGaq9H0KxuV1rVIA9XXLDcfGjvKkM9MZHf4oGAVxyRY+nf6ps
	oeeFsIYJa1GRGISzzZMnHI9cMm6Hi+iJKdqNbUpJzxgkJcbJZ+D4Q47GTThIPWq4uCViit
	HR73mDYMDtZBiG1zD3qSz7b0Qqqe1Zw=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=hts5IT6j;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name;
	spf=pass (imf20.hostedemail.com: domain of chris@chrisdown.name designates 209.85.128.50 as permitted sender) smtp.mailfrom=chris@chrisdown.name
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so1171485e9.1
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 11:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797882976; x=1798487776; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=41yWsboOCuZOJ1XAy2lDRlbsg2yB9uLu2c5qgw+BCDI=;
        b=hts5IT6jzWydyZvVDFIrO07LqZpjaqgm4rd8TCjgvc704oxrUNQoBMmKmRpmoBacPl
         r3SYPMKKJ3wwoTQZs/AmhveCAHTkT6BY3Xy3pLlrdvUoej/GzgramNhy4vn43SkIDfOs
         VhDL+PH1TrS0QrR96+bC/D6G74s225FNq5HD0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882976; x=1798487776;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=41yWsboOCuZOJ1XAy2lDRlbsg2yB9uLu2c5qgw+BCDI=;
        b=elSVYKQePogAfKoKpw5mir+S3geo6Nmrf4jBFHxcXJz7qR9FwB5UqdD2s2Ctx6Z6AI
         8L9zqudR9AgVzlMF5heDlk6VSFAjqxnOTGc7b6/O6E6GhsEyqgTT6PqaIm2ZguimK7dn
         /UYw63iU5TiDMc6y/lvYKe49V5rr1f75hcIvio6ThMSND1As8suHecuYbTxIKo4eFNXT
         ombI/tknR485bTdHnxj7dCN0JFU0iBfXoL3b4Yen1tworUrI8/O8Ah69Dab0vbHBd3Mm
         mdczq8nC/Bp0HTldmarXBw/apvNj761DqWJZQVPQcP2MTGVZsAYb3beVu+egXUOzZAgV
         2yhw==
X-Forwarded-Encrypted: i=1; AL+hErE9NyvHEgvKaKrfYHzBoAMvf1Ffr6DwxZwL+HseO6CI97RoyI9pnlBjMZ7PE24iib6YYkZCN9hqyw==@kvack.org
X-Gm-Message-State: AB4q+uGZLXG5GxZT9aaTK1UrfdvxtwUmJjEfp9h0spiwH6IqaCNxG5tV
	Pm42vRGCo4F9R7xDe3Z/5p82XTrOoyQWSUgzYyJFt1XmfmO/lMJCrcIclP4axGIU8mZp9/6QZvc
	LGcbSylQ=
X-Gm-Gg: AZFdTZeLa+CWUgdWRPzGDHUmi/MxrWaJ3fa/mEtNOBbyzddG7nhZCBFcK9C1Nqc/geM
	ydRy6gc2bagkWHTESKkKPLvXdkzeZnmXS179yGmPVg3vh6Q2ftXyEx5LyKTzDNBJwvsEmoOGeFq
	GtW6mK/DE+kwMFRIi4roI7iLdBvs/unao6aBLLmk2+8NM7838wLBCUuDcVzBBVEHzUcQ2WfWP1q
	4QxPZhbkkX8P+FO8g8IkjP6AHMdIVd72R0KHsO0BwXOY/6IYagIIiKB94gNs+yTHgtg3OhPfpXs
	jCYTgt0nank6eMkmvRXhbncM0je15QfpQkyfAcP3zHOS4pNwMPv7ZpnMxQU/+gh9Fx9+OG3c4gc
	cNafRngEx7CaHMXgy+/JqiIv3GhY0E9ZcOk02VNMV3Gg+I0ur21jhrlokw+lgXNqvmICDIr+hAX
	dz0jjUWmisTbQ1rVbhWzLcpw2mdUhSp+7DMSgyaT2paxlw9/dWiQxZuwV2fSVnLuYM8RhACdVki
	gJu4uw3FVG+ThgoGdW8Dzet6GDHnX26J83VOTpUoRRUfTF3td6MxfX2ArUulMsVZ3LhEMZW5ckL
	GgyaruOa1B/cLOMqFWEI/4+QeJ6USEjEs95EugOoD7zRAdbMnJIjZlKCZR8zK/bP3u7sYSKTVuy
	K8efcxaotwAdysuuqyTSw1j3KVUKHLPBIerQs3Qn+XaQSKWsKezHd9GLvu/f/gR1Db7BJRa0SrL
	CZio7n2fxT+fPGCLJhKs1ISF22PxTgr3wSwR7lR3+b49OxQ0jiiW9y4c9pI4vyrCDdckaIEjPTy
	jf78i+D
X-Received: by 2002:a05:600c:a317:b0:4bd:b730:83ab with SMTP id 5b1f17b1804b1-4bdb73084e5mr91580525e9.5.1797882976253;
        Mon, 21 Dec 2026 11:56:16 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm177352625e9.7.2026.12.21.11.56.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:56:15 -0800 (PST)
Date: Mon, 21 Dec 2026 19:56:13 +0000
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, Paul Moore <paul@paul-moore.com>,
	audit@vger.kernel.org, Kees Cook <kees@kernel.org>,
	Chris Mason <mason@kernel.org>, Willy Tarreau <w@1wt.eu>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>, kernel-team@meta.com
Subject: Re: [PATCH RESEND] mm: unify get_cmdline() and /proc/pid/cmdline
Message-ID: <aymEXRYTH6ON-ZuA@chrisdown.name>
References: <e9037120674765c4b54c6bea454fb100b88442d7.1797724915.git.chris@chrisdown.name>
 <sashiko-outbox-282070@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-282070@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Stat-Signature: 35jt5onnq5wicqtfp8hj338tn1btg5cd
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 9053C1C0015
X-HE-Tag: 1797882977-153879
X-HE-Meta: U2FsdGVkX1/3niwW0Rckv+z8yYlKzAfJ5L3PKYlfN21gObEUsWAjNYpG3WOAyd6SRLyGhWi8pQ5fGQ9PC07gz/7W9ereQZVMLInIucwUWdSJVHuUexysZ5+BFYpgEJZUXCT5vh91jDZ/vjE0qJKxX6coTr0eNPmWPr2M3Bp4BKbBSg9uih4jFosRlm5JG5zHVSb2yNOqOeMMyxbWMqKmpX5rzdjHlbKkkHlIX7DZLjVB55kWwpgJr5ipOp6918HC81PuqxI68HHO80iSjbwFf68yH5CbtdB8ueDxOh38UyUOyijs342G+ClcY1gww0Y4YIYfKwlhfELc1F85jr8MFjOFRz5q2giTnNBFCUV02YKll0bG8m+ApFGWtSHbMR7Fra/X7KxzTvlq/U0gXk04I/zPXpTqgpsLyzAPptoPnIH95w8EyXvWe8GyCwIprgVLmsgpkYfMIF5zJ3hB+tRZSzKq4dtsmrdlouwk/CejrxIYpAdmFOXwo3oD8lJcBZIhA8YIVX9VC8SlxrpY7tfVQxfP51QZf5fbBl4TSFAhaiE4AUvF9ClqzWdE8Q0P/9kCaFdXj3RLdBNwnz7oC/uOULbqWT03nd8+dt+1PKevo1FxVwJMtzYh0pSREFg1bi/o4+/TcmYzFv2hfqnaMzX9PhUES5g40arNKDHEO6N3NMa2oN0WTHvygMqyYMGeFDxfvie2Oy9oS6+gxpqXLdX+SUg/Srf6bJt2NXQwQMQoqzfeGuQXyKx5l3XwjKQgG0CAhVEy+m+mr2IYWPtiomQyLNbt1CnEkc4Uch5B56lG26fzB+kcaxVjjh55AJjoHbbg+aa33FpyveGhpbNLCSLHPU9cb2aEIaHRRdzklo3G7J+BsU8noFjZWFcIa6qwGRWLwnC02wY5g/oRdhWqRsOb+2nfNBwIs+q0n8uY3sLl3CYNIIswGRoV9jA26lwLuW7cFjUs1MDqSJjXmCRKhAS
 d+Y7bkdf
 UdANTY8G1ngWFNU1uNn5MD52pr3v8+gjoQdigzIC9v6vBVlEizVHH1/hcXEUYOwNp3Ss5SGvtXRZTMy9DV8Zr8BbfJSU7sPbgMIX/J929Gn9zqODrg+Z4RM2HRk7cfvAk7+dDRGdKMmzqOBSpQ1ZfUTQ417MZkcm++T6fXyG3MaVT+ENU2eQUCg5S9/KPs+6y7OpYim5mrg3z8p/LdOK3WjJYFhCVdB6GQmT8/aswPJGeSbffb7eD0e8UBT/LAvjqDT04sJEaZJFy3DduljmfDYqiZghCfj3OTmfiPDy5uEqvWcjJboEFctSEaVEJVjOv/ivXdVKlaUvOMw3VWwVZrFWRH44vHlgg19Rr9hg9sPIlrw5oD12wDtyf78BS3UPkkk6bhG0lnfM24HIqqmitHYVpsqwYYU28HzBw70M8gkx4azo7HNj/44zzve51IP9kPxOEoy9jRBhvTcxYU5ty8zt2VlSYydysGQeKN/fwbNNUQHbkDkuGJ0oJOQWwOJMLEkYobJPgydnpRilBDMUWCLM/MZZcN/uJL2Pqy8Eoik9IpO5H3OaDcx/2cauVYUMeDSmoIRGjddDWkQdOylNfoSWZD6Yw3rZOntgulW4IoNJxJHZtTzaZ0MPaFmGiGGdwWExKe4q+C+HvfKJeS39LZ6c79MCqUyv7bXQdCMSRpk5h1jpDHdjYMeQsQCz4FKLP7JgwOp8+SyhSp3mK15Qsr8J8WkRaRsoz1lUFpfs4FbCte9NaqmM9zBBbGQuD1sN6NAVI
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sashiko-bot@kernel.org writes:
>Does routing get_cmdline() through get_mm_cmdline() add avoidable overhead
>for kernel-buffer callers?

It does add a one byte read and a page allocation per call, but I don't
think it's worth a separate path for.

audit_log_proctitle() caches the title in the audit context until the
next exec, and kstrdup_quotable_cmdline() is only used for Yama and
LoadPin's log messages and GPU hang reports. Neither is a path where an
extra small read and allocation would show up.

The read at arg_end - 1 is also how /proc decides whether the task has set
a title, which is the behaviour get_cmdline() is meant to pick up here.
Copying straight into kvec destinations would bring back a second copy loop
to keep in sync with /proc, which kind of defeats the point of this entire
patchset ;-)

