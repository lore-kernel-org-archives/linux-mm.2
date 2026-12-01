Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51C58606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 08:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuvS194F
Received: by kanga.kvack.org (Postfix)
	id 25B256B05BA; Tue,  1 Dec 2026 03:54:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 20BB26B05BB; Tue,  1 Dec 2026 03:54:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0FB2F6B05BC; Tue,  1 Dec 2026 03:54:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E4D716B05BA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 03:54:54 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 81E6F80D92
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:54:54 +0000 (UTC)
X-FDA: 85494804108.12.24462D6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id D1DC5140003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 08:54:52 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WuvS194F;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of netdev-bot+sinfo@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=netdev-bot+sinfo@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796115293;
	b=vnqU6/rHDlGxLCvLpCLsEP3bCQT75FJURsTvg1Cn/Ykm9WiGomvCMsG6QrKf8esCnNb/Yo
	PYi6Bue17rfH+Mi26xfizsoQl619IU0RPiY3yisHYXGb3wT0P/+VlSH20ommN/Al0BYUk6
	bJqIVpW2aV1HkCHA1pOyVH5bU1oNnfk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796115293;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=ugQwu4gZnKdwClr4tGNm/lZaQpExzKXQWO0LVRcbHYnEC0KBBYq1mu/yLy3mTmc6BT+7q/
	Zh8ZnAsPCQmanLDq/OT2rjEvZgchzMxKVmKdEs5PZRGKIJQDEhGCUfEXS+SXJsTieVYnke
	qgKFySQ6PXhN0OOOU6nYEYbYAf/h8pU=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WuvS194F;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of netdev-bot+sinfo@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=netdev-bot+sinfo@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 857AD61B40;
	Tue,  1 Dec 2026 08:54:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7B6E1F00893;
	Tue,  1 Dec 2026 08:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796115291;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WuvS194FmC4SVqqhjlNbfSKzi26S7/SjWzRl02lNbVPzQo3Az+DugrFhnh6DrlqPJ
	 b5PqCf3+WS7nPd2AwYDDXh8SsDECMoK7NrNAuMMhZ4qnnNuS/ITM338l4zLHPhU8QC
	 HXdkcpTJgdU+EQUrsKM7Xo8xDv5guPSbYMhsbNFlq/cxQ0LlzN1aNkzKIJJrwcY/xA
	 TSqaGo2t+f1LuMQifkaIXZaTr8aiN2oEqbCIvEi62wJSfOFpltoFdjL6Mosgv1nRDp
	 tFpcjCSGOKGdAOL0fuEGzu0W1QM4M86Nn55x7pcdlqDfUtiFs/YrH5ZJDvT6q+QTka
	 MxcBA/hifpIjw==
From: netdev-bot+sinfo@kernel.org
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Uladzislau Rezki <urezki@gmail.com>, netdev@vger.kernel.org,
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
 Linus Torvalds <torvalds@linux-foundation.org>,
 "Liam R. Howlett (Google)" <liam@infradead.org>,
 Davidlohr Bueso <dave@stgolabs.net>, Michal Hocko <mhocko@suse.com>,
 Baoquan He <bhe@redhat.com>, Alexander Potapenko <glider@google.com>,
 Andrey Ryabinin <ryabinin.a.a@gmail.com>, Marco Elver <elver@google.com>,
 Michal Hocko <mhocko@kernel.org>,
 Linux Crypto Mailing List <linux-crypto@vger.kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Thomas Graf <tgraf@suug.ch>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 maple-tree@lists.infradead.org, Lorenzo Stoakes <ljs@kernel.org>,
 Chris Mason <mason@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Andrew Ballance <andrewjballance@gmail.com>, stable@vger.kernel.org,
 "David Hildenbrand (Arm)" <david@kernel.org>, Jordan Rife <jordan@jrife.io>,
 Martin KaFai Lau <martin.lau@kernel.org>
Subject: 
 Re: [PATCH net] bpf: udp: Do not call kvmalloc while holding BH spin lock
Date: Tue, 01 Dec 2026 08:54:49 +0000
Message-ID: <179611528924.3305.7865859927988530147@kernel.org>
In-Reply-To: <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
References: <auaFhOa5EBz4gJwK@gondor.apana.org.au>
 <xdzcyoou73blpfdlgy47i2ktrcsffnclerzojpgrxphid54gjc@nicdcvzqx447>
 <auqtTjXhD8is-y9f@gondor.apana.org.au>
 <CAHk-=wiE0KG+jkhmJWifXuAVivtB63WCWtdEpGAex7-T0SHd2g@mail.gmail.com>
 <aurAxRpCwzeyXeVj@gondor.apana.org.au>
 <CAHk-=wgPvbYRcKpQ8WTH-EYZRgMG0KSH+cZxY5-Hyf+X7JjWsw@mail.gmail.com>
 <aurJZ81qnbiHH_P1@gondor.apana.org.au> <ausS3LQNkdc6lBy3@milan>
 <auxDm_YO4oACA_d2@gondor.apana.org.au> <auzOjphJ8DWpXwUy@milan>
 <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspam-User:
X-Rspamd-Queue-Id: D1DC5140003
X-Stat-Signature: sbz9huzscq4u4fbhgeejd1bs78tk6z5m
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796115292-12138
X-HE-Meta: U2FsdGVkX18Fxu9LTJN0fwjHvhcXpB/MZcaBDXDvqmD9oKE0l677cegpQU1HfoWcbXYoz48Qiu4TRZfBI4MhlMzAuXX+vmjs6fxEVSMTbXbRerDPLkWGMZQVXslCAyQXj1JsT3AEPJD2mDZpfxhmYyxSgq/hLLK7v9p+shm8BxL74OEUa1y4ESDbAfP3Rjy4WIDTLg+ZmBqNBJgO/8wsKg6sSaXJuy/PtGJuNZ9TuIYDVEOzpMu8g7X19RXYpOX0kd29EsfawalsPOXqASVG71K/zpajsStR8/KOuAxKUeSGFyQrmlKQCDPq0l7OVbI0aqC6s6bFfQ4FK/hTmcDi2fJREyD4gqe+QY+nVqi20hKyQMlAN7N+XCL2/EqiqW59NLdE8xJLtZ4MyYWsuTR4hMsqKT0UfQ8j9HoMvQzb5Kof/2cr1vXy71rNKBPIX+eiXVhvXcCJ17nO9B07C5ZYf3opvSo/dMA62arjZa+d+j9Xx2qb3cBFJHAnlttlVJ4lm/qpGAMNrRF+Y8LrV7ib307LjAXVrn55qDIBLk/w/+GzeYEikaSV5R6zxTqyR/9oHdSmrlraF7md+djOYP/2IkEIEMdzZCeycgK9OJN/aUcjJJi2ket3vJNynJxFSXqcPcSMJUtBfA+gYz1ct5CNnwtOFv9NQn/xHbulL17qqUjAj95IWLGh0mVUxe1OiV6Vy2oAMJkrZBzPtdQbYg+aiiflDRjr6SZguqajlh0lZ7kwcvm1EkBnvVrrGfJ13Y03gY9x4nlBMVh6A++6mEY2w1NOnZoFh1jGE0jNuXXHm8jnVliTr/A+8i+rwEFI2jyQPzLoO1njVc2rE8xY2Dh9AqxmCSylaqhT7jq48UbSGWRqsjyb0khlqFI5LMyocN5YFqoVkCo1RWigLWLMHpMh3dZMCItV4E9TXbcYKIEGx0YW3RKzaTGeSqiO3HIiXHR/DEDdto58EtZZtFVcZdF
 2/b6S6f1
 JjJ6IwgwtbZ4q9SLzy/I3NKHIayKTNyzW7z+0A57KbGt2otpZ3WmPCVI+30pcEQ6hcRNDIehyWwGcVMS7fjXB0hgXEEvK5oPAirc6h5jBltrEVmkG8Z3+dhUuvyhzES703q8dQj02GzMsnTgQUkkoq9XP2rEAuhHhiOV5C/B8jOwX8Iv/5YRHfjKQltB0/sVIvUT7uq5MrQNGcQWgqZ8qvVBCY6RM043PIF+0i+Lxwat4pHQyfIeeheEacFuQioKFASjd52EHG6RnK/jI9ru3rl56PJdHmawFkUlXfyBOUS6Vi49QLCF94smK/z/RR01aZ1ZXcd8mCLWQVHaBvpQMVzSvMmmrC/k6iNYoyj8KlukzEEWWnpXJbyopbol6H85MYjnkRUpJxT+8JerOUgEG7X2s7c4FWMu4KByTYWmV2GHW9K3SBdndjj1Dgz9k5trQNjOAJrCc58vl08IxQ0hPDXecQD8efdg4GPA7BiZIp7JZLUoraCmE+a0DLUoF57Hu3Uckd3N1xU7F5g8vEjtIfpUnWOgjmsPcxUD7NfHzUTLuQsUBMZ/3eMsXLzKX+uwgE513HhejPY5Kps7vU+LqUnhtPC/Ynop9vvddJ5/2c2tZ2a/3IBf2RXSd9IlLgZjy0+N4481FN8AtYiCwI+ec2wnJNAgz6QM+W1mWhUXWdvtYGWal111E8IvS77k+mp097cL7yC+dm0jEv9e26YOqeHu33NfzRSAgraBsRl2GqQ8Wb4ZEzZ64jP7I4RIx1tXT04kClLnlCeMBckC/3XoLFptVuA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

