Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41719606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 02:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YCJHl2ZS
Received: by kanga.kvack.org (Postfix)
	id 3A36D6B05B0; Sun,  6 Dec 2026 21:25:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 37A846B05B1; Sun,  6 Dec 2026 21:25:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 290DC6B05B5; Sun,  6 Dec 2026 21:25:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E0F576B05B0
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 21:25:08 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D45651C42E7
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:25:06 +0000 (UTC)
X-FDA: 85515594612.30.3F5FCDF
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	by imf20.hostedemail.com (Postfix) with ESMTP id D3A691C0008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:25:04 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YCJHl2ZS;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf20.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.208.177 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796610305;
	b=OTsvSm/+46HHFZjghdWGySLjfnid8cFioCOTthqsiOUAgHb6rqM02G3CmMUWHMvDVUIFGl
	+QWA80ipOp8CLtYlPgygS/Dn91NoosS6Lph0XwUjnT/2ohovT8hBE36vsBEPGgAXBtwTSM
	cYqJFLizkX2y3PT2PzaTX4lJL4xAJ2A=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796610305;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8XBv2Me3Ob01RLkWzeoi2A+LLr1PZiAYxT/oPsdBzzA=;
	b=mocPE7aIpXbmo4yuHp27W/o1xkCc/kNJiE+kA9UB/kclwM3UTaLgu1L5U7pVu8QOfIdZpi
	vkbkWgitFwWGgYRvsvpx7xTa4uP4uScxQtlkMVoU4dwhPkuGrKjvdL1kerkiYEhEZP1QR7
	0TeyF0sGvFaGulZ0bUWHgBWMQNvkAto=
ARC-Authentication-Results: i=2;
	imf20.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=YCJHl2ZS;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf20.hostedemail.com: domain of hanchuanhua802@gmail.com designates 209.85.208.177 as permitted sender) smtp.mailfrom=hanchuanhua802@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b02b618e6cso220551fa.2
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 18:25:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796610303; cv=none;
        d=google.com; s=arc-20260327;
        b=nE8D57ukRJaGd0xGs8iHI0fNaI+2Tyf8eIoNiipqhu8g9hf//3fEKJd4FJVS1GVZoq
         YiMRk0TgIvXOAQY2yvGIJJvSDEAFxMeCuj0lmkeaPMhe26tbUKVjrT9aqMenVx/+R2L2
         z58bcPNoZ9AqQsvDG6V2W5PNTF6jfZnD4nBIYMsq10ynBNpYpbVp1wQKQCjNyv7eO3JY
         QHJmIUpKvxlmSfOh7p9EMieFcaffK2mmj037JOmhIolxBzghByItWnNZc+wfdFkrK1zN
         YqQVkPTSp8D5MCf++3L3v3Yd3WLK0Z0SEMvnef6vEA9GChMy1iPc/I7QgfiS7UuwCQ3R
         ECmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8XBv2Me3Ob01RLkWzeoi2A+LLr1PZiAYxT/oPsdBzzA=;
        fh=DX3Tl7S6SxayPbw7QNH599hEs85XnVibjAhERiahyj4=;
        b=M86fl+mq1iyphA4MNo50YFKrjGsS12lRoVcbySQayiUVCeJVctZROF2a0yB6QLEp8v
         r8aP+rTYhuns+3xImGLMl3esUAykC+D7xBCVMg6ks4X3pfjxNXSqz897c1Dj8xY0sFyj
         IRUbZ/auDzZeTdMbCYnmtefZpTTQLJV6z5l2XNopufZJ8OH56tECtcd0naHecCVIhkUi
         9KSxZH4oDYRvYOVrC2qNJ/5ZUrrTI4A0pG+aRdInPdTTPbwpGvxT4K0rnuDOzs6jLir5
         EnidwyFrWTqaGnQpn8sZMXkEFwA1cO8KQsE3iY1x4uLGWbtSScN+B2ikGBTC/EtlqesL
         LvTA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610303; x=1797215103; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8XBv2Me3Ob01RLkWzeoi2A+LLr1PZiAYxT/oPsdBzzA=;
        b=YCJHl2ZShBmik7zKJdvU84vaKpgfWnn0BgK8G/wrSwM3fXP/ScFldFRX8F2vua7nPU
         bdTev06EpZb2nz1NLf8bvxFoJA9XzpNANBNssAsrewXFdIFdIAumawr1SUW6KlJkk7F7
         q++Kj35+RCXF81A7A5LxiA0U/G1v8m2jwihw9l8rZBPjt2sum7fRxBzIe66dLtA5tltx
         nw7bhVYdEVwVUmpX/DGSDFf+uhJrzu8S2Fg00g2smVfR4TvWdY+OAXYhGdAptPKduQHp
         V04hnGeIyFFZDUrVE6oO+OvsDX2hmYTPVZh9acIP7Z07Sw3A9gePJsgt3+XGyV62NXv6
         9r9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610303; x=1797215103;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8XBv2Me3Ob01RLkWzeoi2A+LLr1PZiAYxT/oPsdBzzA=;
        b=lf/kDl0Ip1/tcy9MpS1u+jcy3CsCcC513AYCVDxuQeXAsduroHiaWInooO8Z8Of1Qh
         T28od6aE26RuemynLpn/8tQAcT1ZEd0m67XjQtpjNR+kNkAdix7jFfu8hFd38FEQySPk
         HbI0BHiDpRLmgoLMBWQugy4k81GD4zIZpZrYzcQ8fLsID10e2PGTgBq1ckkdvdrEHvzq
         f4WJHgNpz7g1d9YJOAtcQ0sgucSuFPkveBdsFbKfN1a2EZQNPlRfHHIBbhOd6jweett0
         OCox5/4Mak4FeqlqmKr3ZWOUBYjzYXtO2HlFhvij6qZVQfxbWKaMdYFAoKsh6Zu3ikfP
         oR1A==
X-Forwarded-Encrypted: i=1; AL+hErH6Er94rqdHvLZvAwsuKkDy511wzpnE/rz42MeqP8crRgUp/SEGzVQnfaX2T8zxycb/5m3YgTV2vA==@kvack.org
X-Gm-Message-State: AB4q+uFS+331TBfSzgfMaodj6VRQw7e1uym9eZkss1knT1r04XqWQSAB
	Bnol7ZCd5iu3y+4vRvc36sfWwgh+JIIUPXMLdfxjXkIVx5r3AfvnWrjRK8Rf49VVuNonIzW/8ih
	7CjlgA+smqIhjUsMQC+jPjIJNw7iXVFg=
X-Gm-Gg: AZFdTZcuecr7qjylaYI0T36yyXGVatshFK+a12r8rvTYf2/4Xgv5G9NXHTNUIWuSqiT
	HOACnOBKh3hc9RaPjXDl91dsxIjLDsKRfHKEy4bDkniPZUuZo+VXCLEh/ArqcXukcon18Qdv8JO
	vZBeVQA1rj16w25lIm+qNahyafwZr9wwYYcrlPwc0faDGhT4FgKHMT4y7qNt4NCIZrz2inzxMwB
	Op4Nr/gtHy5Pqg14i6Ukds3o9xEGOp7nmMm/ZwwkIzZJTO6jIA5TXJcoNWoYo0TY2dqa1FjI9uZ
	1vgbFFsyaW2zuoDKf9edlkACxzfnzZttrWjDgI5885q8YWZi4yQbD6fcH67a7hvdbjk3VVACdoa
	oE9J/aSLRnRycLiljqzzHRYjepnjSmC2PlNudAw==
X-Received: by 2002:a05:651c:145:b0:3a7:7ce9:7530 with SMTP id
 38308e7fff4ca-3b00de5d340mr12125041fa.2.1796610302876; Sun, 06 Dec 2026
 18:25:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205033951.1811578-2-hanchuanhua802@gmail.com> <15fcad9eccb0b9759966c06ed0fa86761ee12394343897f5a94122355dbfaf90@mail.kernel.org>
In-Reply-To: <15fcad9eccb0b9759966c06ed0fa86761ee12394343897f5a94122355dbfaf90@mail.kernel.org>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Mon, 7 Dec 2026 10:24:51 +0800
X-Gm-Features: Aa3M54rY0eeVamLDrDhzJSkT2-G272bgMIn_pz_rjl1Q7C7r46oEFCg2pDcWIss
Message-ID: <CAD0eUrbvZ-kGxKtYJ=X8JWbje=SPHnj0FB+y5uSuCReDPtrvYA@mail.gmail.com>
Subject: Re: [RFC PATCH 1/2] mm/mmap_lock: add try_lock_next_vma()
To: bot+bpf-ci@kernel.org
Cc: surenb@google.com, ljs@kernel.org, liam@infradead.org, 
	akpm@linux-foundation.org, yonghong.song@linux.dev, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	hanchuanhua@xiaomi.com, vbabka@kernel.org, shakeel.butt@linux.dev, 
	pfalcato@suse.de, david@kernel.org, jannh@google.com, martin.lau@linux.dev, 
	song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, baohua@kernel.org, linux-mm@kvack.org, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org, martin.lau@kernel.org, 
	mason@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: D3A691C0008
X-Rspamd-Server: rspam03
X-Stat-Signature: tdwucs8rpuk6wgah56mc3otkqqp19u8d
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796610304-173622
X-HE-Meta: U2FsdGVkX182S/kyu1G0F5ZVkHI2sTJvY2h6KLzMuzjV4bOd985Dj4Mb3vhM428RaiOEVAFOaNOOLOpLcTtH7y69D344qpSQxnt69dFQvSn97KQnnvTL6ts+n/XXF6N6CUqvLVRAi5XIFvaQmE8ybKWCaczE8ZuDFcLfY7yWGgeeLHUiTV7NuVHzA2Fef38JbN7BqYgmHRy+lNWEuzHuvvEDgcL5P2Sf6Uj3ZGLOrBkG95efR4UpgGQhkwXu5cW9aAqig1CjNTk80REzzrmBx7f/vO1Go1vQD23q3jN0Sj1A0zW955nJI1JtJjDpSBx34amckDm861g22dlPWpvfDou35Xiilm2Ohvtkc6NgNeZTWpZhfmAsDp8EHL2fA8C2aU6wtUkdJSEaQGjEtbSw1UXdGWebz8xwgpTtZ05y+gTZveBTfIILNGNl8B8iFWY6uqc/CWDfyRfqh4uIjnqfqdCX2ySXmsi5YPtCG1k/dLfvSB7bLHRAuFlF1VvKsyNeduj0gDs2pVqQirYFLjFa1/H6KmVvpGPsQQzLJn7C0hxrlj5F1f6I/pH4Ojib1MX4Sir2LI3G3NmLT111TVJigDK/qKZvdopWj/rv8S0LqbM9KXT5tAvMcau1rQV9tMMqHjYOui1cUE7VrHMes5CkbSK/u67zkH/NwLe0ZB6smrHU+g8PIjcUAswIy5IHUzs24BLBwenuCsLyE7Uo5QVt9/kMNN11aZiiFWDO0RNfgt0F2fZstR3mcWHGugadM3C2ReVqmlNqWpWQh2qmutmbdD5jNLgat79pgNvGDMgJWZhKOfR7C9t/rGN0/gt3tOu1WHVBdiHBnAtobKWfHD7TdW2vAvvCWqIncCy1Mo4c6dxZcPUx1BJsJLul37F1S1F+KormYlGJceHtIlMS5NsESkrfg42gEbqwWjKLyBmJUBKSBjjZaAg41v9VPMVmFiqso5EXd1rSFtT69LrJw0c
 ddtLEoM9
 KgzAynbvn/FElrhuIi1b+aA6K6EbugGw38yfoevH9aUKpcwMDtcF+WAUxbJ2/X7R7mmTZzGDbDIV8+qm5K+8hnhOX1PQ/UYlSnSnmshB3wxRXlu6gMBQwDQh7u+vnRYRc6o82Tl0zUAGKVxG6TSn662k5JyHzlUzUnAskfgBkCGTR77AMoCjXaTf0vBt/lMN2TDyXeV6kqku8V9vFzVH8oKMerIOxh77m8tYL0fyKPWLkObJos2fLqJtbGzniWu256wL/1ra9ZhC2S2tQETQTdI63qx0RUhEG5bxU+2+pyxCy9aBtDI3mzva+YyHtKjzzE+0lO510PgUiUQd7paW3NLAaCtI7dMI9ehBCTImtVu9aneZ0VMiAEZA1lXHYYR2ekWNpBzm86V3QC+gTfgANJAq9hbf5ZW6T/f4BIp2pLD6UyHC4JpHZxhvovNozKHAxqBN2GV+dPhuDrhJqEWwmJ6+ruvTmcVbzawgzOFDj0GrxmgoVgzB2t+58eId7zdT8GWWFU+t6bfE+1A1Y0Bx7i2mhL7ZwTP2rEW7LINjtSOmNWnWIw/OBDrbwxdtnqEPaIqaMeSGz2YNvEr26Bcn4E5+ahWZ6Swt03A69DiFFYyxRhTiQk0FrtXw12f1I+CAB9/10nDP77ws6AoBgn+Ec14X8oit4KvHRrTscSIwSroP2oa4x9oCI9GNUbnHBoyirsFqu9PmSQQHFuVe8pjqJ4dof/pggAk9OJ1RP6S+mgv+eXwF2rsdTjMOvX6WMBa8OcnWisu3StXe2wzimdcQxJSpK8jhrNRRh4/P6V6+TpkSEWT82pMBU0LIMo/4Uz8HZVJvif/XXRJUL2+k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 5, 2026 at 12:15=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
> Should the cover letter or changelog state that the series depends on
> 44926897b6c2, or should the series wait until that commit is in the targe=
t
> tree?
The series depends on commit 44926897b6c2 ("mm/vma: drop mm
asynchronously in vma_start_read()"), as the cover letter says. That
commit is in mm-hotfixes-unstable, but not yet in mm-unstable or
bpf-next, so the tree tested here does not have it.

Without that commit, try_lock_next_vma() would run __mmdrop() inside
the caller's RCU read side critical section, so it must not go in
before it.

--
Thanks,
Chuanhua

