Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2FB8606A326
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 14:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LpuJYkCj
Received: by kanga.kvack.org (Postfix)
	id 13ACD6B00EF; Mon,  7 Dec 2026 09:40:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 112036B05B5; Mon,  7 Dec 2026 09:40:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 04FAD6B05B8; Mon,  7 Dec 2026 09:40:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D4B1D6B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:40:45 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 726C240A3B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:40:45 +0000 (UTC)
X-FDA: 85517448450.23.0A49F71
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by imf28.hostedemail.com (Postfix) with ESMTP id A44D9C0019
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:40:43 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=LpuJYkCj;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf28.hostedemail.com: domain of 3asUWawsKCK8hjhTTcSgPcQVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--suseendranb.bounces.google.com designates 209.85.215.198 as permitted sender) smtp.mailfrom=3asUWawsKCK8hjhTTcSgPcQVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--suseendranb.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796654443;
	b=N8RwJPQFdnpvjMROi4YNAxXLhtWcCaY1Lke5QkMD4pDpaeI7z5qVZAgvknnJyvT99NF2bZ
	RYsE7kxA81IwCO/sRigPC5Wsei0F7kANkkDS+Cgdl1Nh+QYXdI7uaQJSHRtFt5RPgYdUsD
	0ZhYKNJWpcfjy26ocao6Qf6vYje93Ts=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796654443;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=u3Lg0Ji222gI+CkxwZR0QVnErUOybpJGYqj4C9Y2Cns=;
	b=eTI8dFHBIfSUMfbLTZgdP34Hg2l8srB3ZXe5NTAfUqnzlRDDgXDtKxG/Mr1pGL13lGbXfW
	oTTv33xv0L/pEiSW3kV+dTUm5UrHrSmxYFCHrid4m7tE8PihDKbC+ETNEFF2ZwDN54wbFr
	77eYd5fDFzlWbGxjA0qUteyKhEVNJrg=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=LpuJYkCj;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf28.hostedemail.com: domain of 3asUWawsKCK8hjhTTcSgPcQVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--suseendranb.bounces.google.com designates 209.85.215.198 as permitted sender) smtp.mailfrom=3asUWawsKCK8hjhTTcSgPcQVddVaT.RdbaXcjm-bbZkPRZ.dgV@flex--suseendranb.bounces.google.com
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce131c6d29dso2266780a12.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 06:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796654442; x=1797259242; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u3Lg0Ji222gI+CkxwZR0QVnErUOybpJGYqj4C9Y2Cns=;
        b=LpuJYkCjhdhTBcizWR8hxYMWZxqfpLklJ8sJdxarxvlyCgNcFYLfzvr5lcJGTjpGdg
         DdSMam21oI9zDpBsRKWiRW1b9IfCzg0n6c8Kgw9NetaN7sEbRef6/RGL2Jcfilk7RXw5
         zomNlynyefULG1jpQc+akHSpi4oJDL41gE7+0UcqQ9VoiM6tCgueZakHK3WkuTH8HtaB
         SWJ9JwaLpncTJAlvxKzjJLJ59DsgQ+lkdqTIxeXI83Vl8GbHZbVrBPqrn2vLmSvBeAVn
         EBqT6CHsyjQSWldnODmD2TbEJgF5vtyoptrUH3Whag2fp+G8L5GcwWt+wOWANUO+XJIt
         jIxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654442; x=1797259242;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u3Lg0Ji222gI+CkxwZR0QVnErUOybpJGYqj4C9Y2Cns=;
        b=dZD5i+UGRVw5KfgLV4AhdKQuhVCPc1dIgBNIktKcVjYFdKhE5pfvbs7eW69JoLmj3J
         Vb1xSAxUZN7YKnHiKWRFfG0CxrbsGyVbTYvVxNmr/ndqpNts7z4hZEXZn/t+bgbpSL8q
         rlK7QWtBJtpeaqpoZYDVBQLF1c7fEu9/lMgZAfPcsAv5zRyQTucZjrxM+VkeK2f8b9IV
         oVGjywkkYp5lWq8zPx2ymv3Ctrxv9lAjnWWq2TbI/LyIkAowFNhlC1fJEHgLdMATKN/s
         zkGlbiDzwJ5xzzz2NagwKRcdkqTwnYKuXx3XWcxGKUCdG5QuMWHiLCiYry7Bhr15YWcv
         MWSw==
X-Forwarded-Encrypted: i=1; AL+hErFvOdgl8im8kUm3maIOlibTmZzXfP4u1vTlHNjRjlku5mkKM7tyKWLVB7InQ8Zr/FflIGXAh30ZaQ==@kvack.org
X-Gm-Message-State: APuU4Z8BORm6WumF4WCHgIVsTj7lahXv1xUvHHxh8In2//Rd94G36TME
	3OJzmllUseAG3iO54i7PEmU9ua5L0U/o0r/HR0QlxCILICiSoCyQRDV+u7zO6t2E2x5009OhkWe
	gwAzhlzVHyvl44nT6bDzelL/P+g==
X-Received: from pgcjt10-n2.prod.google.com ([2002:a05:6a02:8b0a:20b0:cd8:baff:81d8])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:9684:b0:417:df56:5b7c with SMTP id adf61e73a8af0-417df565c68mr3864505637.16.1796654442213;
 Mon, 07 Dec 2026 06:40:42 -0800 (PST)
Date: Mon,  7 Dec 2026 14:40:35 +0000
In-Reply-To: <axMgXKkaFfD7OKoG@chrisdown.name>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-2-suseendranb@google.com> <axMgXKkaFfD7OKoG@chrisdown.name>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207144037.2079479-1-suseendranb@google.com>
Subject: Re: [RFC PATCH 01/11] mm/cma: clamp multi-range search to 4G and
 honor memblock flags
From: Suseendran Bhaskaran <suseendranb@google.com>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>, 
	Alison Schofield <alison.schofield@intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Changyuan Lyu <changyuanl@google.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, David Rientjes <rientjes@google.com>, 
	Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>, 
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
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
X-Rspamd-Queue-Id: A44D9C0019
X-Stat-Signature: 4hcnpy1jziwka1ucoyuu4yj38n7exrpg
X-Rspam-User:
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796654443-34396
X-HE-Meta: U2FsdGVkX1/WfIseOv8KDr/IFyLP+mvkoYHAkJv4OSCg7IHN0KBw7qsoB9h/CBywfTOr151nq3Jt2xoi2xBK1gl3IuFA7F8IVbCEbew25ECpPu6NQj4GbT6gbatLyvFuYAT6ijKXCXFDA/czWW96Y92VWUFlIMHHnnGuADN/EIc2vz/Va6fGQGLoWouxG8o+F6+WpD64w+dX/ZHTVquIGEJnthFij91PzbovPShoT9EQg9ghtkWoZu5F7hpvvJ6Ik2DpC4402nTrGvmabS+TjymJCuUpOjZpzQSdccRD/LbuhPkp0GleKWLNeQOBqqs670y/prXo3ghdg/E8pLL6HJ/SnmrNEU6XqgqoAcskg6c0UuVbdbDGsAbY23GeLx9lNHrkkfTQHFeDQIc/JJVFhj5JALxmzum/6+WTVqWBw2tkHpQiXF6f85kbNf0HojYd6LRwl2Go17kUOKXlfX1ICJD43V3XwHH95bXTzOacblAqrB+IdgJpW40JefmPM6aMRmZCev9R7CRvTxrsxIpUIImruVN5EcU0Tvym0lKc7ghBy7tauNf/KV5h1g0Qk5vyZ8t9FKYo2sSHA+NgFrWmatNlBFdLba97ukz6OCcfOhkoVlCY+ZOM+WhmMo87yHyG+2UTQaQx4MWfwoxKH1JlMxzCRWsb3JqYn++AgZIRGSnYKrBlIdJpS8YsDJj0PGYFP4vAZ89FiKvPIHcDcdVp9J92sHBLRjivWzi99yDWrmBKSHu3B5ORn+BbBdm+b3yoqrTL5oRvd3iF1QZlji/pAPWMxQnsVFFK32Dj/tsQZi8oysCNIfV1pdzEIc2NY7TWAO3pVWO/nzTMg3CIfGTF15sg6y2MdofNl0WWbyHdRsobphOQcwEfLH5MN3nCHhcW886u6g94blFqPx5f4m7DRpIo7qGzNogIsytwe6IQXXTviBPxhw8n5wKmpQ+Nga14KaktEPZfY2ZlVdi9jmH
 1psuNWkv
 ocj8fIbVJmH8E7pUcoTHsZGTs1ChY5TmdnbnQUdvqfj/M1WEdV604/Qrc9QVTrlzTwR4y4uEsPDXEe4i8F1nHXtOXW2sV/2q068PEQKV6iPsvgttGSZ+CRY8m0371maHtbl5VzpDYOC7lLoOw7vRf2iFrnfHBv5oeGlUg4+t0wCKQgrkCevV7a55hoviRHl0lFuyOYbMA+Je0YX2dx2qYPBikRfTpCkF8INMJ6XDZjAgqyrwn0kLgpplzk0s7UuCDclp+K1hw1agMepxRe0UV7/T3s6IWV5Mx3mCK7rNFYvjrmW/R9MxahOx1ZIlO8C5Tk1yjhHG01rK/YClhcIwma869wSGvbHXz16VCEXgGaCd3RtYxp9PG8OTADqbZpy93IyVmYfwWDEVX6cgGLqoMvFmYWqIJoeItiIjqtvzDz3XDSvZB/7QImorjUk6v/CkzBH09wEJoM3DUyb9rI1+hnG05cNoblImBt33c27arT8oiER+PdInVNf8exXisONmlQOTejVKN/aPeRZxd3OfGM1RZ3X9S/0VIV9q2jnqV7ohCVLeYBUDm5PVvJpiZe8Vjw6TgRBtP/7fwxY5YXtowkOcGFnAgUET9WrR8BIm5od389BvUVpBT6FaUF1ldPE+SQPNr+1DFQ/4sq/i9aL2fbGNDB+ca/kawiuGNcfgUAoJiQTf8c/1rrijQg+KHUSReexBTSboyKZbOYRjb1cJe6nb8xRdyfP2V0PggOoufhds6KpYyBFhq8lYdDCrQjAyURSXVcsR9t8TzOqJlqh7rxhgtg17XscbTCudLNWghsORVyHdtB/VJPl2FQAJP4SqgfCF/kFN4DtfTz43Nol0u9zU57ECsAUUIiLZHGi1cAlYD8fGUa9qGFaPtQtF1gA7MrwK+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chris,

Thanks for testing this, catching Mike's 4 GiB fix in mm-new, and
carrying the pared-down flags fix in your series [1].

I'll drop this from v1 of the extmem series.

[1] https://lore.kernel.org/all/d111263f759cdf0ecbe91347784ee3f862f798bd.1796592593.git.chris@chrisdown.name/

Thanks,
Suseendran

