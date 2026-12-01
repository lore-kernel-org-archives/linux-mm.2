Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9FE31606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlMV12Ll
Received: by kanga.kvack.org (Postfix)
	id A36846B05C2; Tue,  1 Dec 2026 11:32:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0E806B05C9; Tue,  1 Dec 2026 11:32:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 924AD6B05CB; Tue,  1 Dec 2026 11:32:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 683286B05C2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:32:48 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E9D76804E4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:32:47 +0000 (UTC)
X-FDA: 85495957974.28.4E1AC56
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	by imf28.hostedemail.com (Postfix) with ESMTP id 1F850C0011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:32:45 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FlMV12Ll;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.181 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796142766;
	b=uhnmo3d5IZwMSjj/CpXRv0MdXzGagcOi4Y2bUpJK64rtvgp9zEa3/QKA622MWSUrtYqIHC
	ZZZZ8iENZ+NaQ6SqCnIubhHNZWR/E/A/phYmrMA+dwtOcUTwO1FrcHoM7p/jFMfq+bPVKI
	3uPwduiOguIOlr1ViZuFszyXu65ZZTE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796142766;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SZ9zv6Hi+EJrPZUWkjP5ivW213pdL1EVrCk2E/RTjI8=;
	b=eulMQWW7XonYoBH5cwpp5k4CD2LUdYfna7/ZrGT9JeHftEzlxBPMx62MXBE+MkuJPkb86q
	USZPJTlb8kXtRk566nskiVZU3xUEKF2Cl7xwUBCbvKPtBnABdBHcK3v4ucTg9v7VqRHq3e
	M2g4uj/FwnSeGmREZQIwyEd1vwW465A=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=FlMV12Ll;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf28.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.181 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55c4e670fc6so86763931cf.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 08:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142765; x=1796747565; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SZ9zv6Hi+EJrPZUWkjP5ivW213pdL1EVrCk2E/RTjI8=;
        b=FlMV12Ll5oJzX0QSMozBO6EHdu1FkE3psdkRBWLtfK8Xrv04i1Lpg2ka46K+gt//Vy
         4aFsO1J44tvPVZJFJp/62LKEKUXbKcQ/mvS3n+XnvVwPn8wz97c7moiJr1Yw9eONvmsv
         243KCLAg+Knr8sCGNOb3IrKVkXU7l01nOzfH+UgTM41I7ofkylqHOzgKT9jHoiVfFh2N
         hvcRlCo0KC7qfjyhpN1ZxsGpcROoW2E+OnA7GsZQpcoCrZ/JORHeVt/8tCEiJqL8cQUt
         gvQe1CuGYgJBHMKgSVa8t7Hy6qcEcRK6QnN/Z+hK33r0zp2xCbvXj7R01A0X9xH290fk
         Eavw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142765; x=1796747565;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SZ9zv6Hi+EJrPZUWkjP5ivW213pdL1EVrCk2E/RTjI8=;
        b=O3QMR2/SM0RgHEkUjHc8qd2bwyORnRyWPFKcjBMztMsFAO7u/ZtARe1fvN0zN8Ill7
         ufITD7JoH0PW3dHdko5nXPr7zMPZWK80ou6MeBwtyPYlBnpD+KyEqq72dpWUWixX02/H
         F7s98fQwsfIq4qaZNlj0mod/hCZaWJim8BMs1N7b2FUCGPWrPCLJmhlXV7UhcnNuCY3l
         pECGSUFwWQvXGwKJSaoeLeWTcryXO/2Vm8VVix8h7AwBQ0PEl9a9yMo96Dz1kFJb/ZNo
         5WzfrInB+NlB/JBxO5UhDN5JzBIqWWUPX/+Jl7ZMZ5qZiFtMCups18Y0ExBCAWwaOOzc
         P86w==
X-Forwarded-Encrypted: i=1; AL+hErGoR+Brs9yaqzeS+hGdSttLMlW77TJ8WkVi2bofzvZyodcNmA2uIHON0kwTd/4wPx4beLLr58bY2w==@kvack.org
X-Gm-Message-State: APuU4Z90OA61pfxU2IrMEL6EkpP4YRt2WJ9b1wtA9zvZjfg6CCJ077d7
	vWVW5/ZuGUBKJ6Tk+w6T6r4GPczWY1wEGIpiH2XnWAijayANIT2ghhGI
X-Gm-Gg: AZFdTZfDqYjM3DxCjM0t8tAd1qVPhNjSxf0jp85d6POYvLUY/VFhULOMMA63RGz4icq
	R9baMbpXDv61kkMzWbmVmfn+OzkOhUHiUjnEajKPsmcNvcWm7X2e1sB7d+HJV3QkkBPUwWLYc0q
	y5TeyWaExbzRDhtMNY9uTQ8RgCjGhgbTKZrZ5LRt7uu9RmugMM7xUxFye4r/W6Koj/WFViDpLF0
	O8iAfJo0Dy7hbPljbSnl0q4MnQtpGZHNsR7al4CACt53AM2PicxkpGFosso98fRjBDEC33RjbZJ
	5un5xaK3y0nviKEq467HPVHajXc0sj1KWqGqsr3Je44tP8nvFqVlBtXg/3+/AyQmVBhI/dIKQQP
	Dvg7bQxv8l6yweMOcLQFNsuCLp/0H++RZm0KLX5B6paoHGlAGH9qq6kGNY+5fdFUri5wDkRg1QM
	LdWBkBvjtnqgpuqOG+YR2zjmo8JSbt9QomBFL8kySa6T7ixJdD3SinzieRE3R69wt0IryJ0RLj5
	YMx/pg6tS6N2xcu8jAKEs54kT4IOjIANmsBo7tlUhIW5BdiQ8n7iNnhNiw+SSeS4nI+C1jp6tSb
	RFKwtAvLyiPXbqYqsxhqhSpSceKzPlpVAVuCYdnfFiiTBxGdEHJUMBOyKaD5X4GvvVXbLSVsFUZ
	TsofKIw==
X-Received: by 2002:a05:622a:5984:b0:555:e775:5d84 with SMTP id d75a77b69052e-55d76a3c660mr735627911cf.44.1796142765111;
        Tue, 01 Dec 2026 08:32:45 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7882ea2dsm313920881cf.15.2026.12.01.08.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:32:44 -0800 (PST)
Date: Tue, 01 Dec 2026 19:32:42 +0300
Message-ID: <d702930d5b486dd1b8a7ec4de135e62b.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Xu Xin <xu.xin@linux.dev>,
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/3] selftests/mm: skip tests when FOLL_FORCE writes are denied
In-Reply-To: <8484220d-2c65-4143-a798-e5d293ad1e7a@kernel.org>
References: <20261201162600.42818-1-ndokutovich@gmail.com>
 <8484220d-2c65-4143-a798-e5d293ad1e7a@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: gqmxr4qyo31nb1ndhguk6e6z1syikfd9
X-Rspamd-Queue-Id: 1F850C0011
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796142765-195386
X-HE-Meta: U2FsdGVkX18HJtUbtwc2B9VB1iWgBcU7n5qep1XNV0rWQNzBXlVXdMNV9XEJf6hZgVTC2KPIAn2g259kaGk1lfh3t/BkTQev4jFx1wPVKyt6xpsYgP9j/nL1hrvJcRnI500kLTSBLuU55kfsq0fDiup65pubfzUxD3owmoDjrn7adStgwtwGF0ieHxoY+KhJfR0qY0ZybA1Zlt153VQAgUpAoNx+VwILrkHiIkMwBSqVf9rZ/frZXJoT9cD9vGKNOA7o7NMXatcD8rZ4Woz+GJjTQZzDFDzxoB5+MUQILEo4LlCzL3csr2PF/jhjK7W4ao90pZ8AOLF1tUtHwwR79/5UVTCss8qwYQBtHnHT4KPfkuBvrcLYjvA5fBSdM+Yw7SF7aXzI+GdssOBI3rltfeeELgQ3r1NFmahzgXV8UkhToY/7vXExKay2yctx4a9hWftN3ITd2VAGh1wp8omekHEFccD2Qc7MyD0Ta7rRagQcTCr/JhCZMMUl0TUPZ4G8rfwyE4I7tLg9TowfwW3HvfBehkJ1BxDtb8sMWPWOUHrFGfDG52gr9tFaANtp7ynbXKl8/Dh2o+pGPpQ2HaPePmidCvol3r9vzJgwFHT8H2SMWtSmeU4GRZGZoiKk2gpZrVDguAhIxMziIilMh5xSNVMbDi6mgvj3XLksnUQvbDr0HI2vbIzzPDdgxjrPZXEvHwmx9NrnUDVcwmlYLHMID/jYkWTp8gjBZUOofFF33Sh6Mzv+lhIiFdhy9FYXaC0qIkWsFBrK+jwzHTQlCdg22crH2P86ItemKAs5ImmBbFSizQ4jTx7ptAWn+SC9LV1qwDHZwQkcw4VMYKsaRjNfrydzUdnmCVY5A1rLgBbDfWIZxkNfG8xexgkDo07ENFyRnbJC4tOF5oy8wzYUAoyywVMdyw/3TJQcA7oUi+hYcdpY7PcjLwhILHVfSefBsW6iQ7py+4pUMncJmS2XVf0
 TEKD365z
 6tOeajt5Qe1zVsETC3mNZh6F0W1ifyOwT74rsXZo/WIPj2+hBCaLRkaN8u1PhpdfNrucRl7F3NIvCQvcQhU6Ir8IE5LJkrB5Nggz0yS2RuY9SIl5e7GZvLFiN47RHtOGLyHqnIwgIthj20tyA8NFcbFmebBgFqs0ZigKi56CMWWyXkV/8DYBpzmEv7aB1QnBRLB95wG3ChjXgm5DExr5E6oAvpA47SqsS9GkvhjRUHu4Wgg1yDun8ZzUoBHGyls7f9UU7O7OzMvY1MjaYQSugZMWYtyLiyjpeu3V/3TdEcFbJXwifY9ox0xgFOnMLgod1GIPmO4B01H5E3D/dCoSKxXwOG5SvrGCYc6nNCWnQ6kguGHfH10bCMcumX4UtXXdDgai0Xqw1oFEHlhXJZlsFSy7zjLJowH6W24eVTe5DKISqlMvcYfGJV4aj4d6EMhCWE0IqMJ6FWpA7uaP9kX/3zhdC6Wjq2bS/heVSZS5NBGO+4qllTA14NpG5EX00PtTqsiyqzMOCvaYCVo86imJwm3DlEhcghi7d8Fw+50CQ8N5F7PHxIKXrxVMh8P+kBBuGju3FrdHkfxvWe92QF/VJTQ/pE3zhdpPm9YFGMiBwCVkdVM73e6HmPtKQ9hwsMkT2hk6FuGOXsXv81LhH6Lj+I2PeI0kJplehtaQtstld6Amk5u+ADPL/2hJIJ4ywq/nL6vjWYK//pcLrjS9P9jhlCv9VGWDFmUTlYz8STH2kWCCx+i5xMZxXuuehXA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sorry about that - v4 went out before your comments on v3 reached me, and
the result is exactly the mess you describe; please ignore v4.

On v3 you asked under which circumstances the inconclusive branch is taken:
only if mmap(), open() or lseek() fail, or if write() returns anything other
than 1 or -EIO, which cannot happen on a freshly mapped anonymous page.
I'll drop that branch and reduce the comment and the commit message to the
minimum.

I'll send a single v5 with "FOLL_FORCE write not available" and wait for
review before touching the series again.

