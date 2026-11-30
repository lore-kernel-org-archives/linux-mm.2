Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85A4B606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 12:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVJicwf3
Received: by kanga.kvack.org (Postfix)
	id A5C226B05B2; Mon, 30 Nov 2026 07:28:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0C996B05B3; Mon, 30 Nov 2026 07:28:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8FB7F6B05B4; Mon, 30 Nov 2026 07:28:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6C12F6B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 07:28:48 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id EC3781C40C5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:28:46 +0000 (UTC)
X-FDA: 85491714252.21.22D7099
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 172D512000F
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:28:44 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SVJicwf3;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796041725;
	b=qtw1TjnVh7vcSS6KLbNAE8v69kI6TwSx1uSMHExTd4vPqyOAcB/AuWR3dYOOxAzqJVi403
	tiC0Flw9STDTdwoL9YjA2lC6habmt1MqVdeqTxmCsJvZrfgsHdzqdaGKX6aHZm8adKTgVC
	Ay7o/KbRvsQ2LnRanpHWrae6RIw9uSY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796041725;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PDEaG3CvakDmh3LXMkErVEoqjqb7PsNaA66o7/m4zGE=;
	b=CFZXlTI6KO4NYrO2vTODH0fkxVNumQjHcjuJA5CFmQLlYwc+LuzPxtGMOm0hLf+PrqrptB
	0e7aDwCHFLzIyqYc285/aCoTooq/JP4XctuN5KoJUPNqRCoeHyjY1w3cn4zHldc9s5u236
	GcTceNyD+1n93VrFYS+gIW46848LhfA=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SVJicwf3;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9B18861FBC;
	Mon, 30 Nov 2026 12:28:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25F481F000C1;
	Mon, 30 Nov 2026 12:28:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041724;
	bh=PDEaG3CvakDmh3LXMkErVEoqjqb7PsNaA66o7/m4zGE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=SVJicwf3zY2qPmWprxqxDilPWM7J5/mGrYa8EqQO8YugfHBFg1gtSGqWq15Z72IGu
	 L3+98XXSM2ePeNzd20CrybEJ43nX2JzYls5mXRZfcT17eage9+Lyjuz2x9YOs58jtL
	 tC6MYfR/dkwAB7Pc5f9gRnIS5C14GeHQHMolPYwgVxUOY4J3q1RTPBl3NnkP6QiSAk
	 Dn8T1yEy65no+Itv1KLUjurlit0IweyyncA0KKe6rkwKOoXkK78eWcnZHuhIKT2FaE
	 KzeSBzhD1nYh+VrSo7Ob8ORArgOmM4Yk4fZj1IcIwKDFdsGL+8B8nhJbTbqnDlErzj
	 pi9Blm1Gsl6NA==
Message-ID: <fd74f7c0-df00-4a4d-88ff-524498cec916@kernel.org>
Date: Mon, 30 Nov 2026 13:28:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] mm/mprotect: fix unpaired notifier start at address 0
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Jan Harkes
 <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu,
 Andrew Morton <akpm@linux-foundation.org>,
 David Rheinsberg <david@readahead.eu>, Hugh Dickins <hughd@google.com>,
 Vlastimil Babka <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Jann Horn <jannh@google.com>, Alex Shi <alexs@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Pedro Falcato <pfalcato@suse.de>,
 David Rientjes <rientjes@google.com>, Rik van Riel <riel@redhat.com>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, =?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?=
 <mirq-linux@rere.qmqm.pl>, Arnd Bergmann <arnd@arndb.de>,
 Stephen Rothwell <sfr@canb.auug.org.au>,
 Muhammad Usama Anjum <usama.anjum@arm.com>
Cc: codalist@coda.cs.cmu.edu, linux-mm@kvack.org,
 Andrei Vagin <avagin@gmail.com>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Chris Mason <mason@kernel.org>
References: <20261127-mlock-madvise-mprotect-ai-fixes-v1-0-e46b2b1eb435@kernel.org>
 <20261127-mlock-madvise-mprotect-ai-fixes-v1-3-e46b2b1eb435@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261127-mlock-madvise-mprotect-ai-fixes-v1-3-e46b2b1eb435@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 172D512000F
X-Stat-Signature: by7d5bs9zys9pmzks87zqbzwu3cdweqs
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796041724-197717
X-HE-Meta: U2FsdGVkX1+X4DocelBFRi+ooZcOBtmzCeHwDABzdXvTelfGsVOvMeo2bI76dXSOEU7CG4aR0mruoBY3B+aLpaTv1S3oYYGm9Fm22FPPSEBcHc6tG7FS7KuSFNByTl+j4AS+i/aqoA8nl15oyiEBKtXdbWPHmSdS9UVy8beTbi7NpilXX32tKZuEp8xawW2WviHFN4JVJVJzBm+qsAXEs8iy4sCcN/W3VQarKZcyXDhjmHbt2P+JHtzUxz9SG6gfr0B2QzfSmIzVPgLAkW61DlUj5cE4HzuI6PunkckevAMmy6dl8F7X54QwfotAMcObBHoiSApVnGn0s+qG0Qs6mfL9nWHHOsiHN2+vZ0xi7qT2fof/XBY3yAXKngDb1bRXjlH6qs0/zwSTkGFa5pfApcNv/uz+Sw5Mgiyg335lzctql1ef6q4VfHjmI1ij7xz58pRIJGezyWyl9fJmHhOouJF3FjXk5l8uV6advD6pxHUFLAv1ZPC+GdLQcgqlXcFFREaRH07bMl4D8ZkmksYyEdn+P2sBxkYNHm8trBbMIHENjilMQcbrGLfMSkKSP/TYBoKfh5dbheM82JOBjVs6TV9RRX4nBfVW+uY1ep89B60hy27g6FrzzG89WKEO6DqEK28L7OkIsguzx9L0H7CJF0DzZiZy7nGSMvkPjanMPvDYsgbe3KuOCMZYn8V1wY/6WG4zKN48QnkhZjP//SeFe59I6q927buK1MYyuuMsmJDXaPq72/4wP9ykNE0lgwgZvQIeu2JyCIHZyHREP+3xFg4/ZcqwLC1Qq0p+Jt96lISn79nDqgnGOkoe1m5x3eIrb33ALDnY9QU6AoAz5lG1uDj6V8sPXQHKRQnj+6Shrdi9dhLmVhXml0lUDD/wqk9XfDURjgluDvtIW63/GDsbObXEAgsrVrMYwUTHj/FYjLQ4ZtkP6qJPdTF9BWtC3uBXFwL7xlknimhW/L7RK6Z
 2pup58oc
 sPMa29tE1+CC261I3XXnAY1EmVQGQw3DHq3FXAmK8YeUxkFsc/lEhqtsULE24bdSQaykj1JJSj9orwS5vHMOnfZHNJmMOS7ENXqpOuGrgDmuXxK7nXrAun5eLEqsjk3NTikppajp05TLS8h7LS4r47FpDqsF7Y1i5IV0OhKd0+WFy//weCOSWWlC/Ns/52qdR9erTy3Nvkr4WCotIAZz+0SWP18hgcqEFpM/G/GyNT1bQh2/x1k3pfbobjE97or9Brq+T6uel4Nv32m87qpHUpaQf9Dhdc1v1SXjTo+5dQNXDggyZjTrPGMom/PwSQSbn3STThgTQybo6PIm16I0uHEy+XgbErNz9lYeH1oRRK1mdtSpmGsF1dpw7SjlyqXPXsdBEF20USdqfDfabjh1deLD1UeNnqvYI28wMFFuMKdboZMGZF0lo54MDmH/Tv1pBnjG1oPBsZ9kUF5DW2K+eM8NlinuiUoJnI9B89Dl7ez/1kL8gGKtTTBOat9eT1OuA1gM9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 20:45, Lorenzo Stoakes (ARM) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> A protection change on a VMA that starts at address 0 can leave an MMU
> notifier invalidation open forever.
> 
> Waiters for its end, such as kvm_swap_active_memslots() and
> mmu_interval_read_begin(), then sleep uninterruptibly and never wake up.
> 
> Fix by using a boolean value to track this instead of the start address of
> the range.
> 
> Fixes: a5338093bfb4 ("mm: move mmu notifier call from change_protection to change_pmd_range")
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ ljs: commit msg tweak ]
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

