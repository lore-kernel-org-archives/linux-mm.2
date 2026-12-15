Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E712606A321
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 09:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gq+38D1u
Received: by kanga.kvack.org (Postfix)
	id 7B8806B05B5; Tue, 15 Dec 2026 04:12:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 790EC6B05B6; Tue, 15 Dec 2026 04:12:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6D4B96B05B7; Tue, 15 Dec 2026 04:12:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3FA2A6B05B5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 04:12:13 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 6B1C5A06A8
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:12:11 +0000 (UTC)
X-FDA: 85545650862.25.9E95A53
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	by imf04.hostedemail.com (Postfix) with ESMTP id 8429B40008
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:12:09 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gq+38D1u;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797325929;
	b=H4TK43lFlU4/vnN9f/KvdQjpoUku89/VsCXRsWYA/yk00Z3NsQN+kYv3/s5UY7A5mz3DDs
	7HgDW2++KoVvkgFMzJbjZuivnPx/CzkceYnUazXmjujMPazxB7ZX+74gxvtmZvG+wud1ce
	dsA4aGKJzh493KsWkkgPrlvAG0CLmJc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797325929;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I7WfmzraK5GF6KRQx6UEPFtQZbSZ7fH4KdIKRCgMTIA=;
	b=xoyC0ZrCIeTHXllIg22dGwQcNZNevV0Rc8QpeF/L4YldeO9tLAqeKfb9tJlcFrUN5G7w+k
	Qxk4GcHlFpy0agVmPOto+woOPCd/pq/i+qivWQhT+ug80I3EhKbvVaOdaflox/KCb0caRQ
	t731u7HDRUQc42nud+9qcPsPWbzleq8=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=gq+38D1u;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf04.hostedemail.com: domain of jm5905938@gmail.com designates 74.125.227.131 as permitted sender) smtp.mailfrom=jm5905938@gmail.com
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b8b7405d17so152289a91.0
        for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325928; x=1797930728; darn=kvack.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I7WfmzraK5GF6KRQx6UEPFtQZbSZ7fH4KdIKRCgMTIA=;
        b=gq+38D1ulW8o1QvGkZdAB0dFLN9IMdlqYKwTxbKY2Zmc5bgWz4FbuXCqpRTePckF9O
         +EusFqpvfwNRzpyw6nAyR8xCWmTSucJkNZKXEi+7YYAHYI7NqgiLwlue2LuqId3Q9pMw
         2brgdVovohlMrli58VzmoiHVqWeFdz5Av3Jwh1B9VPgORnW8zZeTz8D9OJtlMaRT8ZUH
         kwIlq3fhrSc8vC8E4XqQZD/TVZIFgn7oSewgIEljeS0mEbGPcYFKfPZnMLeed1RR2GgO
         MzL+wSBP64s4UGyKwiotQGq98IOK11zbj85Eh4Tk4ArpNzHRMtOZ7pd2oGh+JshP5kTX
         Mb+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325928; x=1797930728;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7WfmzraK5GF6KRQx6UEPFtQZbSZ7fH4KdIKRCgMTIA=;
        b=TefvXP8DNfkZt2PvpZHK/FVdeWORKpcmdQtPiNWZk8jkMArqkwkwhzYEUSceW9T2Nw
         j9zpHeWbOb1IXrNmsocX573903z+2mV0c6U9cCH+9sUMQUwXXFqO3jXy1ty6G2hwKtCJ
         E6CVbuPc3pICgFNFAVi0lCebu045sjcWuGyH9fdAXwpqhEp7Id9HI7v7jD+2cAnDv+yM
         w8Wt/ykNByNfES/bXp9ElIArx5/aLjOmKWfuhBS5byir2rEIwlpbegGrSjzg7Tz5NKXQ
         7fWOBKsY6479SSMq5IWnH14NefrW2SP0Ub9RVOodogAqFBX/Ku81KJ73923kczoTPUfz
         7uAQ==
X-Forwarded-Encrypted: i=1; AL+hErHx+jbc/Ikx7A3LLyfnDAF2eRcPLlml3cYIc6QK+tr+RtzuxPYgtVvGGqBGBNg/95+2WQGW+E0i8Q==@kvack.org
X-Gm-Message-State: AB4q+uFznNXPjMQBpimN98zKq7MlZEWJ2sYVXAY8be9wa7NAy3hJooQX
	3QPLR3UEF51FaBVc8Qhx35ffS32lYQypTezEhK4TAIiKvTcyJ2lMaCLm94L97BCy
X-Gm-Gg: AZFdTZeaIxuvF/pYtSMtT6rXk9IQgBAOg8jNZyKcAd9+gEqFf1Pk6UxaEx8IrTEBwZf
	hYpuwAyYQl51vz9keGDQHUOWjhJhwR0liPJDSLRbgwaMJmcGulyfXWUGjv7cZ21bb7dFHWJjPGL
	FoFedHuqk/VHlgpM6E5WzQf2BjwY/OfLvPxr3T0mwUiQS5QZwTixdtU/4CrSJ3ln6Jcy7t2w9Za
	0oo5D58QYO/3AFkGZYpvrpZOpm23mIJUEOY7Tfa4sKcbrd+eMZOETsnYQo/x3qcbrLpLXSk+EzM
	cgxAvSZwi5nNnZVK+KFMicam9CiQUXFqIMA1WWSlbhhojq6EYQw30we6IpDSwictphoLzIi1RmR
	RCAyGiaQCQMjf4HFLe1ILQUUFHVorKSyql4mwTZyvpEJu68nxzt0c3h5Qhv4SVlH8Ta/4JQ73Wz
	mk79b1BsSUH3BuS9YWoZCww0WItnR73jeM2gohLYGpbm8Dx8Rfx6ci+7tW5fi3/cT1WMfCI309g
	PI+DGwP2z3osNLM58/9/iyBxINjYKoRTLD9vNyclfjwA75m5VaxmBYAgm+lZDIjglHryozq7JAs
	WBGYiVXIT0E1gXXi/Tw278DlMZN8p1iKgEQM8NGRmw23IleuZ2CgHnDWIvrrGc6f3MGovdK9dZ5
	s/tfmqjAFG5RTZizJCa87XDe7fSingACvKZcoswiW00CJQHy99XeQfmuF1tJ6uy6UJfY66Px+nL
	j9YOxmJSU=
X-Received: by 2002:a17:90a:e7c1:b0:3b7:e592:979a with SMTP id 98e67ed59e1d1-3b93133181amr1324460a91.8.1797325928261;
        Tue, 15 Dec 2026 01:12:08 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934a153aasm2950514a91.1.2026.12.15.01.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:12:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] selftests/damon: skip drgn-dependent tests when drgn
 is missing
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 20:09:27 +1100
Message-Id: <179732576783.7.12781819739817932559.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: damon@lists.linux.dev, linux-kselftest@vger.kernel.org, 
 linux-mm@kvack.org, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261215090246.686895-1-lienze@kylinos.cn>
References: <20261215090246.686895-1-lienze@kylinos.cn>
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: 4ftjg43aqnnqqwbxofdhdfwboqhgd4ob
X-Rspamd-Queue-Id: 8429B40008
X-HE-Tag: 1797325929-648597
X-HE-Meta: U2FsdGVkX181qt4vfP9izGpjGUudDTAFZZFmGG4etpPRKviJIx2Pyp6taJyWsDohwtjsLKYYc21CVLxZDHhEciiVgKzYg8EXpnJJqfBqHEp0Gp5fgY6W6U7qg+SuyH3Gbk2ur0dEA3YUzAwt7xgODpaaK81tB7LE014fuCP8NluUsSK/NNvHpHqZsxSkcd/trZKapdxNAWDuWrYUOk1Jw4pHUqyP8GBt5+Y4nJAXO5UYUkjGmCQTDu/fKQsYwgI/eQ9JlhOSaLM2Gk19yOsOOedk8A0mvGO3w2u6SqoNwk1qj70FKaoB63X/Hx9k/COU4WD9asreBweEic/ZrMB0llLkTig0oIInIZ1kpYR1hAmi98OkWtaba5Vm30B3qdzHDK83OrIDYZ3iKpY4AOSxpxC7YqcDy8rSHWoFFAhCxIg/FJ59/qc0yLjEs4YImrMqm1ka9l36CAB2qBD+AvFw38tMBGqhxNxUAFFUE5wxd8G5jTH0M5KMOts5as79JgZJcs17aukUO24zHGjnuTPOzio61236iVaMUfiOzYOk7xxSnbO/N9NbIEcQl7S4pkpT1BDeBiJmR0MuCt46QHLVrvQ1vYriOkKje28L6Z/zcFQdPuzdG1fzqtK3T+jmdCsEWKGYtfJiMTeFhzvsUOycavSgiD4UvMeOIZKWgVMknIpLkTrw9h2MMyi56e+WeGJpdwUsqfB61qSqf1laVAfSwNb+/m0xw7T+b5E3yTE3k9qnHyUZLo71ox1wvROTBhRhPgndxZrv7+uq348D8j1VyvTuY+H+EYy9xAKx/kvg/Cn66gp2ANRAL8Wwg3zVW9dWjaIT2zsH/VesNyCiQMzGzb+r7YElx7Ej1riBQdM21Pp5a+VE9ncsFT6TqUD0B/GaeR5Vldg9nBmArSSNoohTdcUlC/Yyr1ikoeabLIogUZlRRnEKq0QrvgxgGY9KlkSjnsgPNS42aQqGAmgygoB
 pfP7gsbD
 8VIviEzv/igvDitDVSPh4Mojdh1NSXbXUS9ziMv447eCXsnK9nIgAfDvl7hIja1p7Zu5rXqPO8KXVdO9mS6VQX+nFazVxVU0CabNTE8RI/LAL4luf7n1sP+MpebMgWScoejC24jnel43ue8Ga0bY8rydbcZX0ErHTOlQhp+uj3DwNFKyTZY2DU9XaDagnf+MtQRDA4nOqj5IhEDwWrGeZ97cfZbzMYkmx6buYTTHonQSEGZkgY9vp2DhTcrwFVh627ZsEQG5Uyxrd4eAipgTIn6/+FpeeHY9rBnYEyQ5qJX9WK1ty+7VALKCoIQKoMrXxa7Ai4X5w3a+e6wtdAC9+91CWWzha0ZB1bBC0lZsiqtT09K0bRpYtGK6K0g/U4upPbiejwLC/17s4DVCAj4hGTL4MLdUIpokO7tFUWMuLBIc/cPyh1eowRJIJzJeWWfgwfM0eZ/unJaQN3HdxpE3XX80ceF1eNHl7zBpDxEiF0vVw8cJt7jAKA6aPUIa0o36Flw7lJJAstSzB049WlGu/EIeTPwGHnMmbdX4qx1W/e6JFtQIG0GIA4lci++z/u95SYZB28nA1iAP7ahHpYVyB4IMCsFoOZ0Rp4u/kyb1hIlAefKsLF9me3XWIZIALB4HGeEpp0tRChPs9Rn+olZSZb/z3CNtVgwiw1DfaBGbc7fwJve2IiLzT3tS4PslZURkpj16Bv9HXSKPM+Os=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Enze,

On Tue, 15 Dec 2026 17:02:46 +0800 Enze Li wrote:

> An unready test environment does not mean DAMON is broken, so these
> tests should skip rather than fail.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir

