Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89A76606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 18:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VpkrmycU
Received: by kanga.kvack.org (Postfix)
	id 093A56B00EF; Sat,  5 Dec 2026 13:17:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 01D5B6B05B1; Sat,  5 Dec 2026 13:17:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E000C6B05B2; Sat,  5 Dec 2026 13:17:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A9F146B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:17:26 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F2C8A1A0375
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 18:17:25 +0000 (UTC)
X-FDA: 85510736850.26.EA221FB
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	by imf16.hostedemail.com (Postfix) with ESMTP id 980A5180003
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 18:17:23 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=VpkrmycU;
	spf=pass (imf16.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796494644;
	b=PXD+nQhuiPHYt+D3zMw2gSXy2GcTnhlkEUKzeXxp8jwY0oOJt694vY5dYdEyraCnaMhwKV
	K2m8vT3jYGUHome2tbpeGhJF/Yz/imNgxFwp+Cit/dR5cjv8a/gUyPqVJuLLlEaqdo1BFV
	TRG8d28uSrT+7eMqYT9wkWAMaqkWyXo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796494644;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b46Nu2LpA+i4SN0yvmDZrPnLQRKkeD6BfmAr3UkHCF4=;
	b=1+J6ZetZLeYhsTgG6umOyMP42w9jpeFhWi6MnAwq424Sz2gZYG22UUFn3BtYxy78uvyuWM
	cYu6Ho1G4eZdNqhZZO2ZEAsaN5xdoKIzbgl+P+AK8SBYO1SmB5vAea1JBLKMTiUuRHyQnL
	rsM3iFPPt9L4JG9e39fKhQv3oiBPFIY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=redhat.com header.s=mimecast20190719 header.b=VpkrmycU;
	spf=pass (imf16.hostedemail.com: domain of oleg@redhat.com designates 170.10.129.124 as permitted sender) smtp.mailfrom=oleg@redhat.com;
	dmarc=pass (policy=quarantine) header.from=redhat.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796494643;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=b46Nu2LpA+i4SN0yvmDZrPnLQRKkeD6BfmAr3UkHCF4=;
	b=VpkrmycUEoN4pPQib+0G1+EZGtfy36cmJzrHgG29mz+nRUT9w2+puVYh/JsosS8U5tq/w6
	Do1jAfWIOF7sFk+hi8zLx1mVWVEP5yLVux/3YbZYE31HsE/O2ScEZPh1JcfeDs5z6MGggr
	pLfp2hU412sJ/otDVWpRYNMqFrERIdE=
X-MC-Rep: binary re single
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-593-eJr1IYbSM8W53RaiaHyHsA-1; Sat,
 5 Dec 2026 18:17:17 +0000
X-MC-Unique: eJr1IYbSM8W53RaiaHyHsA-1
X-Mimecast-MFC-AGG-ID: eJr1IYbSM8W53RaiaHyHsA_1796494633
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1D8D6180055B;
	Sat,  5 Dec 2026 18:17:11 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 271DDC1A;
	Sat,  5 Dec 2026 18:17:01 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Sat,  5 Dec 2026 19:17:10 +0100 (CET)
Date: Sat, 5 Dec 2026 19:17:00 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Chris Mason <mason@kernel.org>
Cc: Nickolai Zeldovich <nickolai@csail.mit.edu>, brauner@kernel.org,
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org,
	Felix Kuehling <felix.kuehling@amd.com>,
	amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org,
	peterz@infradead.org, mingo@redhat.com, kees@kernel.org,
	viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org,
	hannes@cmpxchg.org, mkoutny@suse.com, bsingharora@gmail.com,
	eddyz87@gmail.com, memxor@gmail.com, yonghong.song@linux.dev,
	martin.lau@linux.dev, song@kernel.org, jolsa@kernel.org,
	emil@etsalapatis.com, ihor.solodrai@linux.dev,
	sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH] change next_thread() to use list_next_entry_circular()
Message-ID: <axRVHMxacbVWuY86@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <axQ02FJTsnV-P6jA@redhat.com>
 <1796489438.1.353697.0@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <1796489438.1.353697.0@kernel.org>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95
X-Mimecast-MFC-PROC-ID: JBRYqrvz_xX2OMasbld6WGJoFsvaGf6DsYo2xoOTn70_1796494633
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Stat-Signature: khpdqhaw9qdhqyic5drd1nfgcwh1kfwm
X-Rspam-User:
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 980A5180003
X-Rspamd-Server: rspam01
X-HE-Tag: 1796494643-161533
X-HE-Meta: U2FsdGVkX1/lV3dgqGpsVvXB8O57k6t3dGhrJDvnmlQj/QNadAfZRRnnJhIycD2UyRf8f0H3jUctjvdZwKIio60iMKhy36oBqr/sAlkFvRKeJpLkiF8rsNhMC+5qn5GuW4N+GU+WuNaFfkXQsurKqHT9HvTJ6oDe/UBPbblkw4irUHy/vNhXXobYy1aTY7EdEnDLo4c0ZjupkGOdPKgdGUWfAtiB/n8r7fU+Pshe4jhth7k/ddg/eyUcWKu2KUo9hGFRkWBd7q6XkoKaEZwQfBJkZNBuT5mNByKOxcu3BYhrq/NX4kGPXlvDlJu/HWLVaWvfE4IANd+O2W5LoOJmXbhllOtUxhAUakTwJRZIDH5V/c+tpjRY/M2frlKm9iLJI/JXCgXZx4kWexDRXI779ektIGdNfSiqui9nYxTJYgDZ6U0JkwCW2E4RROSImaETzx19FKCMVttlUjZFEf/ZnmXyWnwqSaLFClh0ZToc8dx/PB6/TZLHuiO0ekggYq+FfHDGwkz3GI5uwRnm3HDB56e8cvl+44oyPGFuCMq6mxuqNtUE36OaSJRRffUAondEmYXsiNRQweMVKIhRezC9Ix3raaC4944Z9nA28cJoHWJIZRLK5hXv9B+G3DsgU0ejAbPVt1A0mCdY9leJZZedbuqOfXWk1moyg9kYpu3mpaQbqvGZej47/jJ5sPOm8pl0O38D16SpTxge0/xb2do72efuqimUY/voFWY+VihqmF6SRO4OhrMSCkMgE/DGpQpfImQVHiPQfqG6B5bz+aZbMgVb3VgX42TIDu7sKvy6PpIZyE2/FK/Ib6DLfuSDbhqLfwRo5sTtsKkF37KU96znM3V735wPbLmEnQdelpyoefoNFTB/SRYTRqC2zBUGAQ+neX2oYnDGcu7Uzn9XN2rID+kwDTXRLM6uQVorIYUkYU5WqzL9k8bO0+E7lO6uiDGJe35hn3ujq3oNOgtl1Xx
 Ic9Chtx0
 bh41vh2pzNYZYPhDVpSfpt+d8GQ8CzDOUiU9g75vFif7H0AnMiGPzN4PyJ/ubpx4AGs8Qoaxmh+IXM5B0V1vYTTMkB4yiCA9tDB+WDKoPONwpZ6A8CL2VHDl6aKU7dePQSMxBmUU/Mu1vdbClYmOw6xeqNlkpYrAClQogUHjAXpzPdGHHuCoex4kvLEnjhfmFHR64V/ktUxkUOh2y1SojL31VGHWdAdyvSf58xHnKNXFcujd/aOU8lvic2ZJE3Vqu8yyUKbenxvfgTpJU+vNFJNvjqNc3TyN7oIFFrP+VQKlq2SyRJ7EKj4x91MrK0YZgpaVNX+lO9NFeE5XS1lZnI7UYkKaxlhjn3c4Rebd9ffx9MfyxumQau1hlDf2LjgYOlGIasGBonDDNQgpDZIjoiS4e90jC7c8PqM1QGjJ5C8ijPofJqjv+s50oxVB462ZrRQQU2YrBr1SOfqxqW3G2da8ZtZKzXNFgaNgUBX4JzozmYjwiH1+7BtZ+QUZNUvPcdM0Jwv9KruKGPlG1YbU6qCoHtK9oBUfS7f3ksFcD7laAs0XRoBn5IGeDcqlJXo0WgeakR2MzYZZ9LMs11+OlNz9RaLjSbTJWZ0eMzUbJaJnp7k7GVkD7XwxiOXKdsOqiy9OenbwDULuQiwD7uL+M42DS9Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/05, Chris Mason wrote:
>
> On Sat, Dec 5, 2026, at 10:59 AM, Oleg Nesterov wrote:
> > TODO: we actually need an list_next_entry_circular_rcu() which we
> > don't have yet.
>
> It looks like we don't need it if check_unsafe_exec() uses for_each_thread(),
> like in patch 2 of my series.  With your change, everything else that calls
> next_thread() holds siglock or tasklist_lock.

Yes (although I need to recheck just in case).

But OTOH, if we add a simpler _rcu variant we don't need to change
check_unsafe_exec() ;)

And in general this makes more sense to me, this way
for_other_threads/next_thread/while_each_thread can have other
rcu-protected users.

Oleg.


