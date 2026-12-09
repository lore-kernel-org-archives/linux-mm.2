Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E223606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QTxttrhP
Received: by kanga.kvack.org (Postfix)
	id 6B4B66B05B4; Wed,  9 Dec 2026 11:59:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68C1A6B05C3; Wed,  9 Dec 2026 11:59:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5A20E6B05C4; Wed,  9 Dec 2026 11:59:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 336526B05B4
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:59:49 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 953D61C3C61
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:59:48 +0000 (UTC)
X-FDA: 85525056456.25.35C2075
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	by imf24.hostedemail.com (Postfix) with ESMTP id 95056180011
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:59:46 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QTxttrhP;
	spf=pass (imf24.hostedemail.com: domain of glider@google.com designates 74.125.82.50 as permitted sender) smtp.mailfrom=glider@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796835586;
	b=sWk/7RY3V811h7hIrW7CKazd4Gl5Sy4AaitDntkD4a60Bvy291vzBiQxWuwsF6VLnQA1LC
	JZZ3mEHm1I4Q+LiA0zkWb5dlw279oEm5XbCOPnUQP46ZVO7J1TeG2NUyNd/hUolAxq9kJH
	7VkPCFbQaKwxp5v9GopglymGMfK+9k8=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796835586;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EVsufkOOHvliabjABADCe90c8a04A9BKfgXwQw2WtUQ=;
	b=LIssDPFVK3bPILKnSdfZ8mYEIyRS60kf3LRd58eMQxV3w9YBsFDGOLw5fmuIcfm+T1zMph
	pMcaMw/clZN0mIhj92VyfhNk5kG4Ub+hHMCS3ugEuZu6HqjpqBM77M67Kjko+DNevqJGk0
	plXZCv9H/PnlGL8X8fAreN82NkqEwHk=
ARC-Authentication-Results: i=2;
	imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=QTxttrhP;
	spf=pass (imf24.hostedemail.com: domain of glider@google.com designates 74.125.82.50 as permitted sender) smtp.mailfrom=glider@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-15ea896ddc8so1608875c88.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 08:59:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796835585; cv=none;
        d=google.com; s=arc-20260327;
        b=EI+4dkZxjoLG52iAdyUCS0DieCPuDW7C/tGyfCYx1lJd7h6W71DTI6Nm9Z6+rjNpp2
         l2u5tdFSKPf8+ghFw2YqwJC7deMHglED6HHTSkD6YWPxvlKZhFFqxoN6yA2cea2EzLVt
         TwP9ztl19sQMw5KP8T7XzxUD35Oz5oYPerOk9NJrgfRq/kSlUOqMVWfzvc+NTMqSFjmp
         Wzr8kjKofy8rGkgfXev4W8EP6J2DdOwdcRPTFcVr9Gq1buFO/LzRZ86oMvGSwAmnLatM
         tS/yw81YPsnAy3Bd3UzEjf7GH22bBEHn5Sd3nZwfnVx6MFCs1Hi56yqWuKATZwCvzRz3
         1KQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EVsufkOOHvliabjABADCe90c8a04A9BKfgXwQw2WtUQ=;
        fh=mzC4LIrqJBSR7mdl1VEaqIugHBw88onwEVUHByyOmXU=;
        b=l01ndTREowNCp1TRcrI2HDb/sMunlKDOYM7TRj7xGGgTszQrAzZF13ctrKCkg41OvS
         VVepvcZ0X5CfqERfN9ltf0rXBx7+y6w90erXcUNQ+++FrpkLSIFxNywCjjwtL0lfKQRG
         PoWnRtmZqQMEa4qxRK0N1lJK3XVJenTzpqojuKV02YNQcO6L09gh9h/jnsrpidfDQO3K
         Ex9LX2x8BSfSd7RlUseOtGoCF0YCduALelxV/5CrRF2ljoGlS2ledqS0LqcPiCNnME4M
         NqZWdUtaXeFwJj80j8jz9YxUWSTPiQdMRUCu4gzjX0mnk+djVI3c2XD0Gnu7DU5k5IbJ
         YAuQ==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796835585; x=1797440385; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EVsufkOOHvliabjABADCe90c8a04A9BKfgXwQw2WtUQ=;
        b=QTxttrhPpTLFqHK0MMzL0HzedHle8A5jav+5b7DlZR4K4N1R105sb0Byn6e7/tJmhO
         QOMm16OjCFiAkkcD8uBFq7mYj2gXT8YJ/cbYG9z9ssIb/hWBFd9i1PL7cjClG0WrVane
         DhHtdJ6+T14Lu686nszi7GgiSpiXP+u3Y0nAGiGjePa30OLArHL2AMOG7oCwCNJVQ/Eo
         CPpRlNFRD/H23y38ge3uSPrmtMRCdmC41q3tCEwxNRciB6ld5bvd12mB0swFn8t88XWV
         9iKyB3rwCbAFu3AD/Msu29/gMkd1JlTIBlMfp2hHcxdABKxfRsTQdNpoWnD2wAEyDHT1
         neAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835585; x=1797440385;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EVsufkOOHvliabjABADCe90c8a04A9BKfgXwQw2WtUQ=;
        b=BW1uIxbPOKkwwA3UVKZYmOylwySV+eHlFOCo9oG9D4O54//YtfNPMh1xJRM+V8a8Hw
         0SuDs1xFwD8KYOfPg0gKkzgZ8ROFA0sKc58mCMsu3UxLHb3A42Om0+S5QKnaLD3rfHBu
         UT39WRjUu7cQbRl9uEmy9AM1XRsWc8Xn96zt2jape0fgc85cXA+O8wn7oSnosvkeRH/4
         3FNn5jWyBe8JagfAmbZ4RE4srTY1Iv5yjs58jhy31uXLFfPt+3yO/XkOhAfs6zNPTlQJ
         fTQHXQ1RRoi7NFbmEyvDUXCM46QnfOIvJjE1+J/bYaUOm6OmuIPWynvLgRhibrk/PnsD
         5deg==
X-Forwarded-Encrypted: i=1; AL+hErG8RFCCcFAqAulIPKIlCUrdao2WGLLCqr6l5LJ7PXHk8Kdy3rU2Xl/6xG+1eI6lS4J8QfWPTdqdTg==@kvack.org
X-Gm-Message-State: APuU4Z/H+r38E4Srbjnm9S3ROziuV7igorXiX7YepamNwC4EgHm3n16g
	K4/TA4BdJzNoRAsuF02iuxjpmDqGVjGSrA7c9XTbvBwXNI8X87AlN1fVte/ThlSlIxx3ff8c8RR
	XeiwLXMu3+KLZSYEIKR2o0hpKfQQ0nm9gVwS5n2IZ
X-Gm-Gg: AZFdTZecWVfbsAWtpSZbIj9JJ8Dx/rm5u16GUWAUGFj6MqMVQGH0vOZ5ddXlSPRTRjB
	MMkhxIQWZyUlIsIHCt73H1X5qXxozTWRaIOCMrEyszI+1GbP9lwiT8eHUCrsHtiGQMh9ud+8ArU
	yrWPLX08bdhNl4ssIkiDGNjrDzkB5Y7ZFq6oRLfpW5PRiS4lX3HydcHVWh/0kcAv2BPQNqWeuDd
	TrGdtaZSzbbTPuwjBlMzg7vUP23SyR7FKXrf2iqUXp852vjnxBlyPUWN62keGZ9/fEwzvSaMqT3
	2dAK5a7wPZL/rcC0kK0r5dRXrUDnNyYbwPyVpCzGAoa2YO3AmM0FkGoTnOcB55jFK0LhZfyydJl
	dXszF5j4zcccDFn+1+Rf4/DaN1wESvJ04BLj4zdYpeVUX+vT92YNQFI7u4aT1nJiMhGFlDhNVRi
	ZN/0f8rzkvh46Cpt1cagESqVuubHqI6sHj6vn0
X-Received: by 2002:a05:701a:ccd8:20b0:144:fa57:c617 with SMTP id
 a92af1059eb24-1b5fe888bc2mr2621244c88.34.1796835584307; Wed, 09 Dec 2026
 08:59:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203092728.157806-1-hao.ge@linux.dev> <20261203092728.157806-3-hao.ge@linux.dev>
In-Reply-To: <20261203092728.157806-3-hao.ge@linux.dev>
From: Alexander Potapenko <glider@google.com>
Date: Wed, 9 Dec 2026 17:59:07 +0100
X-Gm-Features: Aa3M54rLiUkN3zoX596FJKm4Fq0ErjgtMKEP60HnUg8Fk5OCFHP_zCxq1VNK51g
Message-ID: <CAG_fn=Xde25JscXTXTMjMAOKJySOtUFGYxeYJdhEtngq_Tax5g@mail.gmail.com>
Subject: Re: [PATCH v6 02/10] mm/kmsan: undo the shadow mapping when the
 origin mapping fails
To: Hao Ge <hao.ge@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>, Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>, 
	Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org, 
	kasan-dev@googlegroups.com, linux-mm@kvack.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 95056180011
X-Stat-Signature: xrjefhrt7qxm1qu99tkd8gjxcx5jkjya
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796835586-19429
X-HE-Meta: U2FsdGVkX1/YGKl5jalhLSkx4cUe6QTrrzB7VGtfh1M41FNT3rZc6JonylVmnDQbz4VwkSlkIpjKDrQFTIbKjbhUWgxyoPxWQGt6oG3fjrFtpvAk//YzALznz7loHTNGtZlbSo6T4WIFFC2QGDzgBpIpr8ReaPwufYcMsYysl73OSqv1SQuYWNCeetbySryf3BcL5VoxuswIVVaGBnNUOKpRRSTJXBww8MygGdOoBa3WT3+uPajhSvhSF5qxt1ft3IakPXoYMMiEGYPaVQCZwQ+iQ1jZ8mkih83YMzyiv5E/ZPsc5FccKGgA5NERnC56gGvXhjkQYGrb9P21dC0adjZuF+WvW3YO3x5DZRQUcKcnu0X6AC5nLr9T6ZhPW/7+EwGsoXkJ+HB0DtkQegaiAThw9FZaAIlc450zphOx3WaT44xz9amZHfzYwK+jBayFynvO9piszzX7sMMVT/aEj9RrYajR2aG/2NwwnQFaEv2aoxEwIzwEe2WyRT/LZkn7QCyhj5LwkpjLrpiRUoedfKvAoCiF1KBO/4QF6TOzn2iqvLV3ekZgkGnrV0afk4/gtGbT17GZ9jPxXqIJv8poaMEDbfzYpiawQkFMDPqyIOz7EuSfiT8cGTdZ6JR768UlXLEkAPVB4jnzkChLDMCicD0Ugd5dzY/pnrLEPo4TfhtZPcF9BSDtMkuYbMY3QNVfmQSSHfJ+1A32POrkvc0+4Va1Nv/Sq7ySv+UJkvYZedORba0xjn4BxYLUgqPE4ZFBCPKc4aN4rKlXnWmPFQWpQ7uvweeIyqsJMpvb6VMXsglvfxhMiBNKpGnXLJxExQPTCG0ZJd+iGLmInuP4ijgRcYG8mXmpZ7bZr09o8wWGK0q8mSmSGIV9JJ6Aqr3kYTgVLlsev708rgvbsNo3n0+JZdJb5Rdt6lONDDCM+2BgBPGyUAicljTBbano5LtAcVYnDSk7v71VBaixkaR2ak3
 dl9fRuny
 WiJig/s8nvFYFON/6rlMrr7uO2f4Y/b3BQEux+Itqm7vy4IfN525mTevI1Is14IQ0oVTaokZ6Tam4LsHll2FHzSN8mNce4JSaFCUHBaEjJCLpjJxL+ircM+O6Svix0RIuuYq7elxEnWCQGjeIQkon0ahZ1lLEkBAJvqEtqegFAY30j7p0ylBbglUmLL24YDvv96uVkbA4sALfJlgJ4SAY20gt0TdROsf907fwFvsaQCf7ZOiIG/AS2b8/0iAYx3m03sGtFjJu6qiSOLOhvgmo3uf//J0NDOhxBuE2aI5vhKStzmpnztAmGALcq1BM7rbFAzQ0uUQK3sGBrNqAIWS6hacSPJu/BZMUvmWT83BEa3zU2/4OFoyNnb7+egzWhkPaBuo5wAAfO4T/EE83MdMIkxH8uPzMa0V6MUkU9Qpi3rCugv4oy0ZW8CqNgU2IuFRVDlL1HnvPEVjZwtoNaRsFBYY5hxSc8rKQx4WinTfGfghEQ64BfhYLhm28d2C89UU3u3ckrgNiojrUExPttY30WriGwVXPJOWwXhZyrDOGbb6LX91FnhHpfd8rZbmE2WJHKNa/JcCMImPgeCM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 3, 2026 at 10:27=E2=80=AFAM Hao Ge <hao.ge@linux.dev> wrote:

Hi Hao,

To confirm Suren's reply on the v5 thread, skipping the metadata TLB
flush in kmsan_vunmap_range_noflush() on the lazy-purge path is
intentional. Vmalloc shadow/origin pages are permanent per-page
metadata (we do carve them out), and kmsan_vmap_pages_range_noflush()
flushes both metadata ranges at map time.
(FWIW, kmsan_ioremap_page_range() is missing a matching post-map TLB
flush when ioremap reuses a lazily freed vmalloc VA after a small
INVLPG purge; feel free to send a separate follow-up patch for that if
you'd like, no need to add it to this series.)

> kmsan_vmap_pages_range_noflush() first maps the shadow pages and then
> the origin pages. If the second mapping fails, the first one is left
> mapped, and the callers do not roll it back. The next vmap of the
> same metadata range hits the stale PTEs again and fails with a
> WARN_ON() and -EBUSY in vmap_pages_pte_range().
>
> Undo the shadow mapping on that error path and flush the cache and the
> TLB for the shadow range.  The mapping may still be cached even though
> nothing accessed it, and Documentation/core-api/cachetlb.rst requires
> the cache flush to happen before the page table change and the TLB
> flush after it.
>
> Fixes: 47ebd0310e89 ("mm: kmsan: handle alloc failures in kmsan_vmap_page=
s_range_noflush()")
> Cc: stable@vger.kernel.org

We need to consistently CC stable on all the dependencies.
I think it actually makes little sense for these patches, as KMSAN is
a debugging tool, but feel free to keep the CC.

> Suggested-by: Suren Baghdasaryan <surenb@google.com>
> Signed-off-by: Hao Ge <hao.ge@linux.dev>
With the stable tag sorted out:

Acked-by: Alexander Potapenko <glider@google.com>

