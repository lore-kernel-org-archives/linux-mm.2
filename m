Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4206C606A329
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 21:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GfccmXSp
Received: by kanga.kvack.org (Postfix)
	id 3AA8A6B0998; Thu, 10 Dec 2026 16:19:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 35B046B0999; Thu, 10 Dec 2026 16:19:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 24AB06B099A; Thu, 10 Dec 2026 16:19:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id EFC3D6B0998
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:19:54 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 6E97C160822
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:19:54 +0000 (UTC)
X-FDA: 85529340708.03.3F209BD
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	by imf28.hostedemail.com (Postfix) with ESMTP id 7AF98C0018
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:19:52 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=GfccmXSp;
	spf=pass (imf28.hostedemail.com: domain of jstultz@google.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=jstultz@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796937592;
	b=mMc5b2P5kPJDIWcg0ZzkoLYGKzw/z4vSGxDICzQp3i+LpbsHxXP6cXE7wSSMIPTjxxm+5/
	6Oaj3C5lMhW1TDZ12kpcz7IcFLbdeUc6Xc3SeY0xNGdRzjWEx1kHMGJrpFa/O+GrBpBFWV
	fThjJzafRVZMsoFE0HYROG5ni+gjRek=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796937592;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
	b=sGwPB5MRCwzBsUWr57ZnqrQy8Vj7oAxGVXBoF/OIE1s80p6yDxYETtuaCEmKIeDH3NFRSQ
	QBDBF4r2IzVmdBsfi3dCeGkmj+6SHHj9HMnBaKcCpUsJEs40Pf9LPjj2v5JHGdTYF56oiL
	1j8kusFETcMlOS1m2qSKGAC213lZWwc=
ARC-Authentication-Results: i=2;
	imf28.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=GfccmXSp;
	spf=pass (imf28.hostedemail.com: domain of jstultz@google.com designates 209.85.128.45 as permitted sender) smtp.mailfrom=jstultz@google.com;
	dmarc=pass (policy=reject) header.from=google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so450815e9.0
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 13:19:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937591; cv=none;
        d=google.com; s=arc-20260327;
        b=kPR3J52MiWfWsTsSiIZAOfq81klK7XVe3GZEu3XfDYUONQxWFm8IBF9vapInOa0P9m
         sdyRBJi1YNRdQ0fQgXZ2j0cnZ1pYfjPHRbgVAwJS8CDIVazrMF1xy4nVgtu7lKKuDKYf
         TTo95UYfcr9RrYYPjejJrEva6AZqqM8kzUVQYEU/IemX1bVR31VH/so5KxHL6u6RLp9O
         i0KpQddgimKqYuv9fbUJjJZqTtA1dQ/1gHqN1U1VKBngRkZYh/vZGKfi8b7d2Gq/yEZ4
         34BhkZIrJRhYReAXi2tKUkZFN7JKsUTKTfNK74UBJSzUzHSa6/yZDT/gQYBCDUMv+lkz
         zaGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        fh=AymE5rGP6qPfCrTWflWOpgKbGQPXxkzyTCRZ5r58z04=;
        b=hLJvHSkCyM8pYWsU4tn22CsT8xVFqAL+Uvg0oLMRvSZyE8NBqp5duF0Zfv/mTnf/t8
         MdvZZ8PHvuRt5Rhc3raBjegetjpW2FC21pXl13jpxjgdnYqNs/P7Y15h+7ThzPKjF+Sg
         oBLTPpL+AmgL3mEZOnctky0uhru4NtSlZ2frRlJmPOYYRAkXEawPW6Xkpp3wunmBbbG7
         uY2PZ10KtQE8JLYcU7RTWiP4pFoZXt6IB+1PWGi9ktEqjsdmskWGHik5ZHEDOxn8+CPH
         7G3n3lAyOUwK01MLv8r+5cCcYECOhh/PsZS8fFq8iIg55xmu2ywb9ZkOXB+GLaTiz+/g
         ka3A==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796937591; x=1797542391; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        b=GfccmXSpdHRKglOIaPfuc1/Ib0cHcsQlM3jQXSK0oWmCimFApd0PkXoYTSCy29zEo5
         5kj0nTDAUfoQW2Kdj1SjN0RE+WfIDgtHnTZ+6EdKGne2bOPcWdGwdfIHVV6pUG+44CDP
         9Sw4JaIAO9kq2o2ybGdKcA/u1pTuQAmuL4l4hhecZpk7JgY6HmMimRoj2T/KN915Mhyr
         Al8GtFQqwkKXbfnhe3IonWMrzD0naMkFw7w3Engrvgi7RVG9mNgNpoGTSnKFSW4TD9jt
         jTqHh2mTjyuCQgbQE+EPdoWsGA6lc/CIWQVUFhEOTZNCL+N315ezfIZ16maXDTDoPheN
         NLwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937591; x=1797542391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDocXo9TlAG+b9jB+JmvysEU+Y5yx4UUo58yn7UoU0k=;
        b=GJnSNZyqyZO7s2owhFU10qNJJZtphr3yW3b7hnXEjmoRNlChihB/ilOW5eply/ORL8
         yEZUBJ6lZkMKCZjpQkdhqGX2pyVlbgcSv5wCFUrrTki4lEYRI88TyrWmW/jgrtHWF5qT
         U2w7EHHRAFBlPA1eryVrPpQmJZ/iAMM/57bbOlfzx1OpnhcIvHuNQJ9Vsktfz8Ce2wMP
         owil47Q7VWdnrDeVRdlOMCGWBBZBSqTRN4G5ORy6DCqVI/8yk4rBCofS8OhOFoG2YXYI
         adyWmo9iyYxRuqar12tnVchzCNC2XBiuVN63ri1urOMVv+SuQVQMkFjeG9KojwoWG2Dn
         +hNQ==
X-Forwarded-Encrypted: i=1; AL+hErH270A60cRD1j3lAEWAfsSNXicLmklxJuCKfsSPxe3Q0k/ZTdL2MbiSoMTGJ0Mj3FS1ea9F02NyvQ==@kvack.org
X-Gm-Message-State: APuU4Z+5xzVRyxX6OCdjOVTJvNmUV5XNzxdJDXlGGMeyTaZzr1e2PsoN
	tGgWBP16NiXK0YiT5mGQORC0KK8dQTGmUqgzodPxz/5JA8aHK4jx4gEVyTAjFAHBt7LabILI9Eu
	4lHxF7D4eQ+owK83ku8+uewEPd7ztygoWqbRpc+8=
X-Gm-Gg: AZFdTZfHx/aCE3yJD4Z3tk1o8QR64my3ieA06rU3i6a82HG8r9yg5U2KWppaU/yAcBx
	IG7XjdaMT4MgjUZN2rjCbON3p+S81LAwQY72u2AN2yJuypjNIbFjVin28buXVEoZsSkaAfcYFSr
	ICSNlMnNaErgFptkZknywoaAFe2F609bzocYWNYrFNn1AnToR6lJjD2lWul1JwE66ESxHCxI3pT
	YZZ07eKH1bLc+thbx1Nq7zlO8fAHs085LQY08X7GbhcIVwk3nPBmpsMu50XOuGdK4fuAbwqqzuz
	CxklGZtYrkmWGx54ImarEQkfkKZgmCGK1Q7zzEAslloFFW0wuEutygpILlxjAREn391/5YWneii
	ZdVtu5/m4DA29qmxmUxBAHIFtjS4XCykFnem37VKuYHS908eK14HMxImPVTWw166b/mwIFhD9O5
	NNHAuC9jvqAbREHhxO4nrn84Q5WLy3uuCpHANkPI31GBbRNfpVZYL4lNodOsFXaITE/ZYGCSET5
	ICaxL0qN62wPuJo++nHdBsyJQgS8WNiGQVf00XVMD8Cg/KkBg5avMggbVS8ry5wq6tU0twMl4Q=
X-Received: by 2002:a05:600c:4e8c:b0:4bc:2633:65a7 with SMTP id
 5b1f17b1804b1-4bc279fdd3amr11000565e9.7.1796937590409; Thu, 10 Dec 2026
 13:19:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org> <CANDhNCqPNt9bYZeOOu5TLQn1Xjxa8TQ08P3_E8jdqt1EGcS9qw@mail.gmail.com>
 <ap45rgsbojf3e7hh5lb3bdjnfn6j6b5svz3fxc6pxkvq6ctmde@qnl3qykjs56k>
In-Reply-To: <ap45rgsbojf3e7hh5lb3bdjnfn6j6b5svz3fxc6pxkvq6ctmde@qnl3qykjs56k>
From: John Stultz <jstultz@google.com>
Date: Thu, 10 Dec 2026 13:19:38 -0800
X-Gm-Features: Aa3M54qRPIYIu7CCymqXbUPG3MIA5Mv4VkGdTywOCwmiVFHqvLKnd4ULa8FFjWY
Message-ID: <CANDhNCqB2dmF4sHE1gY3peFVUBJwQ_ed6NpJy9p1BgiLTA=6Ww@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] mm/madvise: add MADV_UNFREE
To: "Liam R. Howlett (Google)" <liam@infradead.org>
Cc: Hirotaka Yamagata <hiro@pisnp.net>, ljs@kernel.org, david@kernel.org, 
	akpm@linux-foundation.org, linux-api@vger.kernel.org, chrisl@kernel.org, 
	kasong@tencent.com, rostedt@goodmis.org, mhiramat@kernel.org, arnd@arndb.de, 
	hannes@cmpxchg.org, mhocko@kernel.org, roman.gushchin@linux.dev, 
	shakeel.butt@linux.dev, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, cgroups@vger.kernel.org, minchan@kernel.org, 
	raging@google.com, ishitatsuyuki@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: s6rfcwn1sfua1m6ri5dn8x8a49m17qns
X-Rspam-User:
X-Rspamd-Queue-Id: 7AF98C0018
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796937592-100951
X-HE-Meta: U2FsdGVkX18SLL3Vok/BsnJtAIcHDDwPCnq2OrKGPjhsBWF+iCj6VbU1iyJAJC9RZeKDIaUuTU4npk0t+fO0mUAsP4/jSDVrWsl/Rb7Kn7debqlu3PoeRzDZpyeChtvBt1ICb2XB2gEFE2VUa+K1Ym86+t8a/ulx2KRE6+SnWLXA7DiyIkxNKHuIWel5RzN0GEuI7F/BUzeYbgTl2LSzoc5MVyFn5e0jkOXu3PTA+gvw49rEEd5Ad2PGO1/9NwsbqlJ1AjXV5P3+luEFJysTPOPiaz3VNW3X2R27r1FCzFKGMs4RFfZzlW+Uw5zxwSe/u4zDVLhQZ8zRPrQ9q2bfNFzAhyxe0KCCLzfSsJZ17mz3k5eMJGKOlVRHwUocj8WssPIX6EJtwQJR1dPKNNf+DfrK5rQ/zxtX9H1pqoPX04StrqIL3kQ69siT4GA99gcYzGht7XnYTptMwJGHHg8oYPPy5CsUsFRjrpchGJxqU1x5inu+N8wk+bkZtzAdSZaATttD56JcuUz+zWuUA2evMl9Zv5npgBUq2a6m5BrPkC2S0e5aKXE9Pt8sSGBolzNpkfjG56w3Tc+p1zUJSVVWvPFBaHeaTeNalnkh6WqpULYtkILVPQVqa6fPAfMWhoQvwfbeiNnF5jyRj/jlqnhuGio3ya7kNZEqsgci4hUgMEnTpfJ+a458ghvq86VWqapqheT3AjugAAFY8L+dL9XI2gLfmYkhusoZFZx5eRdK3+LbT8hemWfFpsuvTtJasI7INE+6xFGAsYpR7FqbgSf6U87GKvKCPO0sSpzTVW7QjQVnQXRCacJCxs2X5b40VEQnU/t8SUK3aZO0in7g/W4MzZkWT1v+3nb8hQLVkJ7NNl0iqW92caFIZ1fkQjmlFnhzDyTYwwslvWAaKtiyXkEPLMk9RktExYzZk/5WN8veFvJBb2wT4m/d28aDeSnqiKDf8jaPY0O8x5CHkzzoXtN
 vfXalBmc
 Q+rpnq2ChdDciRHdM8PlP9Aad3o/jx/YKSCjyPdEwuXAIAdhgXd5nIkDZG5E2vXVTk2X6Q3cUXgOxDjnyTm90I/F40TSm4BOjgCWO+FfvU+UZoUSEyPxj+Rl8z+SThGCu3fERDHuG9/3X+NIKo0IG9yG278UFO9PLjKjzpXVA6JHI57r6Aqzh5oeJynZT+cVP9SEN7anRDLkjxiSd+yKZOu0IKxeWX9w13ak2nFn4vu76i3INklueRevwqSjvAJMc8AU+cM8CU/EbS4zJH9QAp7PQ3YOmJOEVuOqHwmww2w1k5lhVh07UtT+H6CoP5Gsr3xzxJgyL2cDxSwhpFXPyyDM7sNyhcw98jAj4DWKId4eLE1O6bxReyujWj3tJGjuIZMUNH3aeaf5Ei3rnJah6beK6den4b4AN/RDDxwv6zQexvHmtJXb5n+Ni1b77arYszRbRrhT1ZlZjqEVXNs9Svhuj6LpBixOstKk7BJIlwViZlzNvlsmksmg09JBen9UJ8uPL+Aj9gH4REzXSKEQUckznD4Od5LaAMba/6yj0iFk7rRa+0aXMigElHbqAkWGuzXIc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 6:51=E2=80=AFAM Liam R. Howlett (Google)
<liam@infradead.org> wrote:
> On 26/12/09 12:56PM, John Stultz wrote:
> > This may be a little more complex for applications to utilize. As it
> > seems to require them to always have an async design around the task
> > being stopped on a fault (potentially even after UNFREE was called)
> > and having the userfautltd thread to id the buffer and do the re-fill
> > (or I guess have SIGBUS handler with UFFD_FEATURE_SIGBUS?).
> >
> > So I wonder if it might still be useful to have some return value from
> > MADV_UNFREE to signal pages had been discarded?
>
> I don't think this is too difficult to add.
>
> ...but the migration of entires will delay the call return.

Not sure I'm following this bit, I assume it's the cost of actually
evaluating whether each entry is still there or not when marking
UNFREE?
I'll let others with better context comment if that's a problem, but I
suspect its not a major dealbreaker as the old volatile ranges had to
do a similar iterating over the range.

>
> And never written pages would be reported as a lost page (does it
> matter?)

I don't think so, you have to re-fill either way (or intentionally get
zeroed pages).

thanks again!
-john

