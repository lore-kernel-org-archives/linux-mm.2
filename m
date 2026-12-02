Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43C08606A335
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 17:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NeWvykfd
Received: by kanga.kvack.org (Postfix)
	id 462CF6B0646; Wed,  2 Dec 2026 12:41:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 43AB16B065C; Wed,  2 Dec 2026 12:41:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 34F806B065D; Wed,  2 Dec 2026 12:41:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 04AFD6B0646
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:41:51 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 822301603FB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:41:51 +0000 (UTC)
X-FDA: 85499760822.27.3C032DB
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	by imf30.hostedemail.com (Postfix) with ESMTP id A043680010
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 17:41:49 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NeWvykfd;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.49 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796233309;
	b=S6+WrCE1toQlsRKZSfrloSAmDq9ZTBVQsD6vSaAxkrgiJOqW2iJAphpjHl6ki/suG0XGuR
	WQ1pgU7Wg+NbqHgXpdhSLwKKk+e9SEqWtQ0qkWcFUkes7Mzsgj3iXBTTz7/mW0pVjbUGrE
	oXUT+9p27Kz/cYmfen5t1TaYLHW+11E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796233309;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pM28KMoe8Q0tPhUdyP4mXyIlBNFtRGaB+TycHkrIdF4=;
	b=YyY4pmJ/IXWfSyvQXPUQHW4q7wPk1OZaEaDtZmLaMog4dGBLqX3b/cQG6JNnuwFSPg4Q4z
	NFj+8EhNhgtIj3NBt8O22gCmIFHa/iGydjdJ30g992kPR4Y7Zgjuq9xc/PG4NeIe2SlKlN
	kflGy6HEl+y2M3YJcA/XoPk34rCPh5U=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NeWvykfd;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf30.hostedemail.com: domain of david.laight.linux@gmail.com designates 209.85.221.49 as permitted sender) smtp.mailfrom=david.laight.linux@gmail.com
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso8659032f8f.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 09:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233308; x=1796838108; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pM28KMoe8Q0tPhUdyP4mXyIlBNFtRGaB+TycHkrIdF4=;
        b=NeWvykfdMfUkBLWvTsr/g+IxuK69xm6EhCviaeo7QCsGEoeWZK3hKxLoF2WoppD2jg
         PfGVplOw3j6j7ei9tTmy8st7HyK27HaSm9X/f6O9x1bQbUGbUbpuUdgRn2y1LQ2BqcrJ
         pbEmr8ktGgoL/dvCIuoBPjea1c/1anLM2QkIMBbMEcXeZB8VdxiK7dGcBR39umWfisGR
         twm70KhIdWEIB10Yn4gjOusf74UmNyTzVVI0hkk3gOI+CeIxlzud634X+Yl2wnJlfb2N
         W6oitPgGL9eEHDmvqsjWqdOlnuBfyU/gqc7o5P1AY+1oMkpR65EWRIlMbsSya9tJRpyT
         6aGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233308; x=1796838108;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pM28KMoe8Q0tPhUdyP4mXyIlBNFtRGaB+TycHkrIdF4=;
        b=dQk0BUETpEz7rGFWAikzllRM+yk+b0mez2yEpv52u3mlbUE98GGyMug+fV2pjgKt2g
         g2jJv3PMr0yf8nQcPVwNY9YjPL4+12dXAN89y9j0/JDbMnILWtkHSNuheUuhZIlUnI6X
         27D3QF7EfsQHKB4XZiYN6YrT3DooZzPp44zSEfveJXjVLhsel19zeL9Ok1zUpBVRIuVv
         nWYPqSkbANVQPMrmZXz2DZExof+/lYIpEp/bvEAkAimOtBjaGcVIiZZ08FR/sVq2Pwub
         4GBG2FHCsOrqC6m3tdKpTNq290aXM7qTRPasFxSnuRDAEJlfbzfhDrJst6rhdTsjxFry
         Ga1Q==
X-Forwarded-Encrypted: i=1; AL+hErHkYQ6cd8mVkkK8pAWn0U/4+44raHeCmUzP2JM0L78x5w9sOPblGUgrGdf+M7APbLmyWU2tKGmnEA==@kvack.org
X-Gm-Message-State: APuU4Z+5qRFyAkWvH4pptZptyyijCWZUmwUn4ukIk1eAC9M9G7H68rnh
	QnmBw6dgF+rodh0W8ceYvnYd6KwV4rkWVhDAxeMVIqRRZCphqRKbGnLI
X-Gm-Gg: AZFdTZf42LJly5Uhdysn7y+brAxcysS0CN7b7PGodq+hZAK/YVH2WL5A+COmknpysTC
	lFYWc/J7ir3YTDIx6U6L5XOcpmPBLrP3o7ME4O19O51+EvXCwVyKqVLElpnqQG/Rj0gwSQQdLV8
	NIMheUW/HIVjJoXEPZcTbsKma6SO2EYQubIbEyi9Vw5eegww55eacsZObldIDCKQIS240/q3z4K
	o2zhnl1cWRIH/ea7IIVO4mRFrnLGtIRd3TiMAzdN+iSF4oHr2dEfznUxePLK7NVbDuAolyicN6j
	Z0q8G3z2I2JxpsXEKqPaB5uaaXGBHfKTBqB+7Jo+Fs/T1zipQbrKdAJIYi62X+/3fIHsdguP3na
	lokaQYoip3VLQspv8Is1iz/52IR4vhLGmxuxgdkwdEpUVesymap6oDvjgSaHadZZclRWaQkLybS
	rB0LRfblAsj9x107qF0btkBqBIVswMRoMBEfvLH3KghZSlx/5wc0KaUy4s8yJqkmxwqq887gNY+
	YEkjA0F/MnYGgr79TXbfW1rYWZjqCNc7Cjky9ZK6pzWZRdzA+NVKpHBm8yldl3KJ9m1hTyDJ8G8
	3DO6PykW9giutk1j6wrglen8FSUuwlKbKZuklFjwDv6lFR9MWaztadzR/pEh+G+x
X-Received: by 2002:a5d:64ef:0:b0:4b3:e605:15d6 with SMTP id ffacd0b85a97d-4b3e60516a7mr66762343f8f.55.1796233308128;
        Wed, 02 Dec 2026 09:41:48 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm54842436f8f.54.2026.12.02.09.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:41:47 -0800 (PST)
Date: Wed, 2 Dec 2026 17:41:46 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, James Houghton
 <jthoughton@google.com>, Andrew Morton <akpm@linux-foundation.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>,
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini
 <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe
 <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert
 Ou <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh
 Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Steven Rostedt
 <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
Message-ID: <20261202174146.2a41aabb@pumpkin>
In-Reply-To: <b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org>
	<b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: A043680010
X-Rspamd-Server: rspam12
X-Stat-Signature: nzgff831njuy11ute53zcgtx44qm8xhd
X-Spam-Status: No, score=-3.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2 autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796233309-891579
X-HE-Meta: U2FsdGVkX18qsDoDdrJSTGrHezziRblw0zvyUKC8hT1Ls9TnhFeRx2MWSNhFPgGJmkXxd1Um4rwIe0eujDdQHpDJP0KissiQC2G+AyJLq9LqLmNtAoGPnAbhK5Crqwf1SaDcQCHlPunsubIH5mi7TbfMBYlHloWq6r2jl2sCIhBf+ULHHnRCTSeZdesBafUKKXg2d7E39Iiv4qX4kp5cUDB/2mD3voWitLO/klcrLAIRdpnsqJhG2LYMFiDmIRu7pwbJ4N44zC4P//4yA5E3gGrTcCJ8Y6gqmH/8avXTdnCmtvPoPd7/ATb70eo0RpxJ2kbTxJOyjtIYzyZVSUMdwpwplLFL33W+W6xStn07Q/YYYlk2c2BF5DWcq6wihvgkDdYh+wc2NCvYSHJgbakB8XmiZsZD6+DagF6EkZ9HIGfC2dIb64HDSnTdJ/XmlGsnzCAMI73g68Q9wH+z05J+PCHQsoLEiqDK1F2JUcpt1NNat5M/O9HTul6LXFDCFEmtjUTxwkyEsGARM9xTUb6rLJeKGPw6Np8o/R4FtmjsGWq8ZD1Kpfc4r3QjBRGR4UjnKn4W0becqo1SBXsB/kCL2HwdAhz7e2aNbNcjrMMc13PLDVLvr74DnRLHTZmzSySb+uQJ+kvdY99Vg7I8OH/sBGUz7kF42a+9JFSif2BVGLOjJbSSvRcAqfYL4SxThqSh+h7Nzz5QnBmbUjS5oQMQe7Fo6n0B+UAxGYJBDi60Rl3PaoHTI3/TBhd6EjiUCbp0vzht2rgslj31fsrJmdv8ovHxxFg1fdkBRAiNXxkoLVjOG/Iyd+3eZULP8XCAs2iZdb78UvElG9JA8DKQggkT+5wA7xGuGcomjk3UrMCmrHd3qO8LT+0kOb1Q6iOFfH0F7pJHmVq+ee1k359ztwK8ytAirXH3MICewgfzhLMdVZpU4s69Jxg99dxezND4gFqZKX8OneiQ1fized1wEmW
 1EX8R1LX
 5ElZL35OAXFyLIvbOfzo53lEOR076gau72UWjwg7n0NVxzT6T1sRWHlDXdJq7WF7yYz3M80v6sPkT6R7yo1CLPi+RCqtVzSau4WuA3W67oZVGcU0oN8W0HoTOjfcGkm6k4Uj7sEERWUkaTo7j/8chG/Y3nvU4fmDtUWe96YYmzezV38fPUNseNll/4E3T2vFL2uswThPqgmBi8sOHdIbX4hPZjihOxV/+TEhJ/rAeGktDDBJWK7CxNdtiKmTMr3KfcHBzl9P+6W4wVDesFuv/Pc8b05FCbTydoi6erRAWSfcSZ+Diz5N+PlO57NLK/4p9WlfMx78QMq8xPeF6tt0AxkujHTUj4jJdaRaN2KTIG4U2r7pjuoN675jrwCxpFQkDxlNdqz3X6tDGOdDHg5/dH9WalsWyNzaTlCRjXZkxSrYJE6LhS+8MDRwhSgaI3RDGuGFJVJ69rqJ+cAtnOQtf49Xw9NxJXG4W/Jso+0UnGmbKxHUi3NfHRxh6QEuo2DcKhB3o1/x65TmkBTgQGoSpERBgENhnU5rWPd50lEIrRpfZso1NjAMXCPgA198TSA+O1i6b9EYHlMXdooxEkrlS0BQoleHbprFKG73jAHLvDJOEe0MLgdHgeUt5jGyOFq8R2n/iUvNe154ghztwslcJ7hMsVX0NhmHWShDnga3+5JGLELM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 07:24:13 -0800
Dave Hansen <dave.hansen@intel.com> wrote:

> On 12/2/26 07:04, Christophe Leroy (CS GROUP) wrote:
> > Also about the masked user access path, the principle of that path is to
> > be branch-less, the whole purpose was the remove the test/branch from
> > access_ok(). With your new check it is not anymore branch-less  
> 
> Branches themselves are OK.

Sort of - unless they get mispredicted.
They then cost ~40 cycles on my zen-5, and I suspect that is typical.
Even without the spectre v1 issues the 'masked' variants are so much better.

Oh, and then there is the cost of reading current->mm to consider.
That might be a cache-line miss.

> The problem branches are around access
> checks because they potentially allow transient execution paths to skip
> the checking.
> 
> In this case, the new check forces a return before any accesses happen
> or any bounds checks are done. If the new check was incorrectly
> speculated, we'd just have transient execution doing what the
> *architectural* path is allowed to do today.
> 
> I _think_ that's OK, at least from a spectre v1 perspective. But it
> could definitely use some more eyeballs on it.

I think you'd need a user-controllable address that passes the access_ok()
check but then reads from somewhere the user isn't allowed to access.
Unlikely to be possible.

David
 
> 
> I do agree with you about the code size concerns.
> 


