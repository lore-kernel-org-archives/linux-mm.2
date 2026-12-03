Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 04F03606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 00:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=omSGuzGN
Received: by kanga.kvack.org (Postfix)
	id F402B6B00EF; Wed,  2 Dec 2026 19:25:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F17F06B05B1; Wed,  2 Dec 2026 19:25:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E071F6B05B2; Wed,  2 Dec 2026 19:25:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 65FEF6B00EF
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 19:25:15 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 079FB1A051E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:25:15 +0000 (UTC)
X-FDA: 85500777390.16.91FBD14
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by imf31.hostedemail.com (Postfix) with ESMTP id 35CAE20002
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:25:13 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=omSGuzGN;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf31.hostedemail.com: domain of 357YQawsKCPYqsqcclbpYlZemmejc.amkjglsv-kkitYai.mpe@flex--suseendranb.bounces.google.com designates 209.85.210.197 as permitted sender) smtp.mailfrom=357YQawsKCPYqsqcclbpYlZemmejc.amkjglsv-kkitYai.mpe@flex--suseendranb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796257513;
	b=XdAOtdEbizqL1/9F8Mm46FgSJpLlc7kvgGlzH8ygbYhlC9NDmvM5Valnt+luq82Ou0CcY2
	sTH/ASEh8Mp1enPITx0UERUeywqj5/92H3s0fq5PK8t3/zkNWwtnCVWeOOI2RpPZo3vj0K
	n/celFndzwOoUagRIAfmXf8eVmJ7U6Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796257513;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=F+5Ngi9w7Q4q5SmQnzGzUb43dpEkQG/nRC1G7qCCX6M=;
	b=UWWytt+PgLgb5ztAD9RrszR4LhR+4nQOllmhhx8JCo34wheJohHvgiloPSKC5+IUm3BSFi
	ykhElyGbOSvkNgCVEIfJkuQLa/X6U+ZYwPX9rYhyAGJ4IvyShMCyKZMxG/E+A58ktGVBuG
	ylRSam+i6bgLK8W1xkhKFyVpV1R7uNg=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=omSGuzGN;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf31.hostedemail.com: domain of 357YQawsKCPYqsqcclbpYlZemmejc.amkjglsv-kkitYai.mpe@flex--suseendranb.bounces.google.com designates 209.85.210.197 as permitted sender) smtp.mailfrom=357YQawsKCPYqsqcclbpYlZemmejc.amkjglsv-kkitYai.mpe@flex--suseendranb.bounces.google.com
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-89e05d31e54so9898238b3a.1
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 16:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796257512; x=1796862312; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F+5Ngi9w7Q4q5SmQnzGzUb43dpEkQG/nRC1G7qCCX6M=;
        b=omSGuzGNGi8L+0WJplGIKCzF0W09HWPYbW2svbPjSviuDUWC/yWAtCnsgDAAponjwX
         spaksVku9InTy9uPJ/4O9GMjhCDL7jD2mnMm/2cM4yE2idnVySI7ybndAFyoxEr5VGk2
         MR6U+mwPnX0gsaikLQqbj0Um2X//iyid2C9bthl9xi1k31p/bYHnFmFM7tKRIiCvWNSV
         kGKjTJ++V8N6wFyRuUrOmIWtTZ7lhQ/wh8GLjAtSZNhKzFPo8/9t6VFOvGCg5WhJOBuG
         6e7M3hEyRmvuZpCP8uBSJg6ZJ5Zirft6TLiFIcQhokKNXEEzHgT3ak8i6fzJygAP6P1Z
         LwJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796257512; x=1796862312;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+5Ngi9w7Q4q5SmQnzGzUb43dpEkQG/nRC1G7qCCX6M=;
        b=VHOXVA3PpgUbzNZJq75jJNKrBlkGx9ISEkc131f75S7eBby4QpwW+/RdJIZLvuUIvR
         aSPXvb0CAbKhk0ulk3jxeUSbsjxYT5gKnlhk0Mwn3GTryn4CW73qNfwN7jgmVYnCU1CU
         Plj8jk9E4iKhpYrqJQ6SL8yfpEpd1P98hn0rSrTfJzaMS6IhPc/VEZOFQzxElWJU9MaV
         sgRWJjVfRvv7IRMAGFJ2pWwPFogvsVjHpRViShMPITwKCl6J6IAlfDD+z61GNR83ZJeH
         6US34IN/q0HBK1p7ny14i0DjkVtkwPswqF3o7R0Rj/qUls63AZ0zEwcly50we+06VnEo
         P4Ow==
X-Forwarded-Encrypted: i=1; AL+hErE7P1dxYaYj0ERCWE88umpmpAJC21YQHq1qLwAfHWho2eMBbyNfcTwpBeepY0jBgWEmsrRQZIMHeg==@kvack.org
X-Gm-Message-State: APuU4Z8ShtHZdyi5aIVANh5ACpPNTw2cISwJCVh8CEximNzzlMGB64sG
	rV3ZXKp/RF0/4dsqD6VzitRE3JPFLrr7reOqo62K4ug4zO+iOXvkCaGwn87JYIAykIJknYhzgJl
	bWQZE0aAjTEXLMrPIpsM+oL5Kxg==
X-Received: from pfoa6.prod.google.com ([2002:aa7:8646:0:b0:8a1:6f:7af2])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:2c94:b0:893:32df:ebdd with SMTP id d2e1a72fcca58-8c8792a48d8mr40145387b3a.4.1796257511490;
 Wed, 02 Dec 2026 16:25:11 -0800 (PST)
Date: Thu,  3 Dec 2026 00:24:37 +0000
In-Reply-To: <38f6a880-b2ff-491a-910a-f003a01ca0e5@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
 <axAvBGwomUIAwRLo@kernel.org> <38f6a880-b2ff-491a-910a-f003a01ca0e5@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203002447.1164611-1-suseendranb@google.com>
Subject: Re: [RFC PATCH 00/11] mm: NUMA-aware boot memory carving (extmem)
From: Suseendran Bhaskaran <suseendranb@google.com>
To: David Hildenbrand <david@kernel.org>, Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Dan Williams <djbw@kernel.org>, 
	Alexander Graf <graf@amazon.com>, Alison Schofield <alison.schofield@intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Borislav Petkov <bp@alien8.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Changyuan Lyu <changyuanl@google.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	David Rientjes <rientjes@google.com>, Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	Ingo Molnar <mingo@redhat.com>, Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: d9hmwkgi8mr44wbgw4c7rcagxahpjrt3
X-Rspamd-Queue-Id: 35CAE20002
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796257513-83220
X-HE-Meta: U2FsdGVkX19de4debLA3RKhHzyA6cVcQ5pp8gM8a6MLaz3JwnZBjZLwV2XvU/5fCdo5wV0vAgPMsYGDqaQgwqI5mvS/0Av/thNQdznV+4JsEF9tGTt9JIIIiwNo3xai7cyxsb4FHcphbrHBFwHecTDWOcetcw+K3jqshSUyZPxPpfbfx0RgblcQXOp0NLwjqhUOIeXfYXOPl8OTR569gSu3a8UPObVTlDc/462wJrR11uWkDirDhbvxEhswz/DnSwiC4bIGV6rcJRQ+zUeNI2XWwbyff6/BfVBN0ZOKnpeencQFSI8E5vwuCdH8RapzR5wnlNB5yS1bNXgodOKMQORj3Y1FjuKV2iLR48i1Bppmk4bUccmIvrKbrtFmRIX78+tnlxeBmberuYemoEK+7/UDHp/MQC+hUuhaXBd8gfeowea1GDGC2ykV9KVRAjBLwSc+u2KQ+P6XQtJHrr6qjYrFjgiYmWLVbXEjLJHG4CSUlTL9js/KwNCutcyN3fYbz/RxG0V4YNihHDTEwvHldrJiEU73BgzzrEIs3GYSzo+QZ0AsQWvOdB/DShv/p92FdmfoiJ5hW1MuTjrJ21X3ySaMKRaHevSWo4aPL8tpSs/3pTuqTYYiByZF8iNXKKGX1TZvPPQ0su5V+VQqAOM21QBuXldVcWG5k1T8aw1SqaiIpfqQDtcVihXAa4gATVPdpRYh127wwDHi5JqQp6qn48uII4JYHQwdvSsjoDfeuHfCUCzJ3PCqu3an0jIT9eTjAilKfLq5TdzaxEliUaGoqtK8v8l3lKPnvsxHdOzzgaYMZ0UEshXVyjCYtdlt9euu3fFhpLg8vAVZ3+8pJnVL5ozOyo/gnrpP/jjrj4HbB5jj2vv2beNdUq8lXsAhnkB7Uirjtty1Cra39M0CnSOvpQLn4ULHEhOSs9NNrlziNgbQnvuTwErml7n1dpcaE2Y+9YvrcLPRuSpjJehWSh1Z
 xAoyXeis
 ZVRcwG/I9/lhnaILbngT0lE8OawxNnKQ3sj2WDCisqBLqPfBPAV/MMjmkSqcztaQqFuwfXYa7W6EihHwzuj1t6i4Ed4pOWBioiLsrd8/qSfHGKJJav9LZlifG64TWLJIf9aUzi0hdZ9YAFCSsvTi48X3HWA/A5UTfs7wEm44NVwO/8WeTGMeoQcmoduYhnqXExZPNBTbgThHVnxisGU0fZdXBqoB8koeRpq0VU1BPv4xdA7mHIa63NlmaRsAg8F7Q45s2DM1ELRJKErfkdu98y2dztYODU2wXZcD8Pdi9ocSR82qw69xYZzuMeEt9uw5oK/1kRBab5bHWuknio2O07eC4MJtArtpGkh89Q8nbOutGHfsOZmL5eSZqXNtRpJAeT1CdjlCGf3BqAHpaJOSq7A8Eb8iR4kc9hk5zHB+9RhnoDelNQnYgyA4Gu7bsHecgV7iRpdfvqzVwxYOq27zZc7qFfz2ZlaPBNaIt9s9W+uXJu2nQsFuKpU2LA1va0d+DKUMxvcpmgGta14B22r0DhrmVw1GXMOy6aMxSWfNXHXT9QJ6X/pQC0yLnug3giXh7radN3/aUg5ENIepFoA7HD7zzULzrTvFRnDkSSqqX5Z72wN0HTbBWSH7IOwk51qPunT0xboPJCkT+lNICGM1BP0DS6uQ7+mAkezbe3UIop4ebM4yvNTxL38f8GsjvfJCw/nTIc9zHBL53j9r10AcAcEDPsg1SDHz3LS1BYtQMHRQ3dhmYj/iH+VT85V9EnONea0XW0Utl+v61Q3Acld5BBxQ6ZNutPlNuCDG9FuwL7h7TUwskehRP2isz7EiJVzcOyRhQ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mike, David,

Thanks for taking a look and sharing your feedback.

On Wed, Dec 02, 2026 at 04:45:24PM +0200, Mike Rapoport wrote:
> I agree that we need a generic way to define memory carve-outs, but I
> doubt that a command line parameter is the way to go.

The primary requirements I am trying to address are:
 1. An arch-agnostic way to carve out memory across ACPI x86_64,
    ACPI arm64, and DT arm64 without per-host firmware changes.
 2. NUMA-aware carving without hardcoding machine-specific physical
    addresses or firmware holes.
 3. Preserving the exact carved ranges across KHO kexec.

Specifying the carveout via the kernel command line was the most
straightforward way I could see to satisfy those across both ACPI and
DT platforms. If you have a different mechanism in mind, I would be
glad to hear it and explore that direction.

> That sounds backwards to me. These ranges should not be mapped from
> the start.

Agree that not mapping them in the first place would be much cleaner.
Because init_mem_mapping() (x86_64) and paging_init() (arm64) currently
run before NUMA discovery (ACPI SRAT / DT), carving per-node in the
kernel meant RAM was already mapped and had to be unmapped pre-SMP.

Please let me know if there is a cleaner way to avoid mapping them from
the start (for example, parsing NUMA topology before setting up the
direct map, if that's an option).

On Wed, Dec 02, 2026 at 04:10:37PM +0100, David Hildenbrand (Arm) wrote:
> And I am also not convinced that we want more of special+weird core-mm
> infrastructure KHO for ("mm/extmem: preserve carved regions across KHO
> kexec").

The motivation here is live-updating hosts where carved regions back
running VMs and the exact same physical ranges and contents must survive
KHO kexec.

Existing KHO preservation mechanisms (reserve_mem= and
kho_preserve_pages()) operate on System RAM tracked in memblock.memory
with boot struct page arrays, whereas carved external regions are
removed from memblock.memory before struct page allocation. Because cold
boot specifies sizes rather than fixed physical addresses, Patch 11
saves the resolved region descriptors in a KHO subtree so the next
kernel revives the exact same ranges.

If there is a cleaner way to preserve those resolved ranges across kexec
without adding KHO support to core mm, I would be happy to explore it.

Thanks,
Suseendran

