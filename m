Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27AD8606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 18:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZ5J6kLe
Received: by kanga.kvack.org (Postfix)
	id 49F536B05B0; Fri, 11 Dec 2026 13:51:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 477056B05B1; Fri, 11 Dec 2026 13:51:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 38D076B05B2; Fri, 11 Dec 2026 13:51:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D4F7C6B05B0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:51:45 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4F9CB120B4E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:51:45 +0000 (UTC)
X-FDA: 85532596170.01.8025F2A
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	by imf09.hostedemail.com (Postfix) with ESMTP id 7342E140005
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 18:51:43 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iZ5J6kLe;
	spf=pass (imf09.hostedemail.com: domain of bxrrosbusiness@gmail.com designates 209.85.221.49 as permitted sender) smtp.mailfrom=bxrrosbusiness@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797015103;
	b=3yFCr0RCkEH1qS+nynHJiTVU6DO9rlMMSbnt81YJ5TvtV7zbkSgIm9RYpw93TJjsKurBkw
	6ZgLIy87ogKsDBvhBR097RmdEThO2qKytS/5SKrTsq2I/5pQKyxfswgJk6AMyrmZVYj0gR
	lWKmMZ5P4FhpRzmTKOq66HifIBAWEv4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797015103;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bAAumjJnXz0bf81L5fvu7v9lRjlsdRD5BkUEtJUMT7E=;
	b=ZoEXxv26tp81Wh2wAeiSBQhUn+eBD/YtHxBzxiZlKOzri31TVbd1OrGdk4xuUO8U9u/pWk
	veHsAMlZcHK+ysGXMwDc9k3btbjkWs/KZvNIB2YGGevL3gJEcEGGAXqlAD3mNFl9a3zCTL
	UqHYIqPcerBdPYak4dAm30sazrGdGN8=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=iZ5J6kLe;
	spf=pass (imf09.hostedemail.com: domain of bxrrosbusiness@gmail.com designates 209.85.221.49 as permitted sender) smtp.mailfrom=bxrrosbusiness@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a358881793so773310f8f.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:51:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797015102; x=1797619902; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bAAumjJnXz0bf81L5fvu7v9lRjlsdRD5BkUEtJUMT7E=;
        b=iZ5J6kLeSbmSkfNc47VgAc7DuKLFCRO5ce60X5ueaioOpGk3R1NCJstUUtfRjVRgxU
         xxt+J8hKqeCyogWMnyJPkeNV/4yy6iRfX3qrmk96qVNbpmHvEK7uOgZVj/8nFqITULrf
         MFiBn6nx22pLtFy7UwSYID6mgSG06GIHWEL/HawOfJFyAG7YbgKFDvEbV+LCRpxnz4v5
         dvMe7eANBngFSP0r8++BT4AeY35pLuxA0DBgILAsYYh5AptSH9vfRDQgkMF49pVQO4CZ
         WBmqcovPXU//3hHjA+t8GFsbcSdRDGByPaODJ2P4lLSLk+Y2XsbjBrGZ+rRvY1LMNHuk
         Rn8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015102; x=1797619902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bAAumjJnXz0bf81L5fvu7v9lRjlsdRD5BkUEtJUMT7E=;
        b=zLPItNqjCaf5tvy0mFy5ge3wo2oh9U7Gcs7jI5WR2elg9oBPKIibj1KGNogddaznv6
         hjgCcuCdkonIAPhFbju9YGPjiS4DqtwZ7C8ebkkjFJRjksKEUtLC7G1J4pV2MbGkWcK+
         7628868iY+0vK79NS+KIJWn3jQnhFSC+agyjasU4Af/Vv2udpo8064Cymto2uD1aVDsy
         lK2duR0XEwsQf4lfDazP88x8dsU3uJxjZTGNFJHDhGgCbU6ddKtbqLVfiDjXwL5F86JQ
         PDEQjU6qAITAVeBaVe+CNbV31Vb7lt2Wq20q3iKQrD/HUuE/KRiTC6HMlYzfZz4jct3l
         FOtA==
X-Forwarded-Encrypted: i=1; AL+hErHyb07nFRk1X4YTseTORShs/eglppCs63ouVYD25KQSayXmy2GM+pFKTKEMnvdVl0jnjSJQ4igF/Q==@kvack.org
X-Gm-Message-State: APuU4Z+ZVglqO7El1GixhuEf+rSUP0TlxAF+dlEMtO5X9+vb/s++yJrx
	GijH35B9TSisYTWN/APkIDOwYal5Ir+yNcjrsucU5ihLjDQM7UmhalFf
X-Gm-Gg: AZFdTZebTpTXD3XBiMI5qHttYoQyhY688y0ZxS5MRS7JvoVaZrjiEEiumHrpiRSikgm
	+xU4f0D483u/4DUZpwiCE2lkhz13rAmsGFk3Mb1afmj1LcIQSiXqWvj/YgwOgMsh555ewTW0Wlm
	XpsQ2BV5ZwZGdApZ3vL2onKF/aau/7BQwGaGZtd7YAc5ewMgBgCdBdBWiDla/NLgRqcqjQ4bz1L
	npNLUs3AbXn9HJptNBA/FeXmpRXichluvzLLV48xYYC2XHJo5txASgSdB8JH1V+PzE19rCH4+8k
	XtjTLh0D2ddfY+ddnlUlbOytD8QJLPOTvdyhtgMH61YeOSwGWUzfHcduJScaFFRDODd4Qyotyt4
	Qbck1IrrZaLgPS2hH1Kv0axCkCViHHEi1nZ474Nrlh7FbSUU+Fpkie373MvN3yOGnB1O6Hefsb8
	31fReTAAfg9u6AsTu4BHW0yvoyRd16WHiRKdgwfyCQGKoIDZkFQErQ6L4bUBsNtya2kZIDkOFb9
	m4aRvefnIV+8ePMUO3mgJd6ek9szRhpxTWUqKXNklbhMbcuPqEjp5NFqZcnmv21m/G5lN+uuS0T
	jJJyvbyY8JCepDGwobGXuChBxPFkY/nr8nGHrsCt3HWGjy5tSDLSb7rk5l7yUA==
X-Received: by 2002:a05:600c:3b2a:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bc27a10e15mr72870095e9.17.1797015101672;
        Fri, 11 Dec 2026 10:51:41 -0800 (PST)
Received: from barros-lenovo-ideapadloq.lan ([2001:818:ea89:7900:5e73:4c2e:6c44:5c72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7ab52sm7498080f8f.28.2026.12.11.10.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:51:41 -0800 (PST)
From: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
To: SJ Park <sj@kernel.org>
Cc: Krishna Iyer <kiyer@crusoe.ai>,
	damon@lists.linux.dev,
	linux-mm@kvack.org
Subject: Re: mm/damon: CPU TLB hides THP accesses (damon-tests THP 'always' case)
Date: Fri, 11 Dec 2026 18:51:36 +0000
Message-ID: <20261211185137.142553-1-bxrrosbusiness@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161549.95682-1-sj@kernel.org>
References: <20261209192616.314864-1-bxrrosbusiness@gmail.com> <20261210021341.94285-1-sj@kernel.org> <20261210161528.13158-1-bxrrosbusiness@gmail.com> <20261211014919.93383-1-sj@kernel.org> <20261211072250.206907-1-bxrrosbusiness@gmail.com> <20261211161549.95682-1-sj@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 3u144u8ucgtu6kk6393n4q4fsqdniksy
X-Rspam-User:
X-Rspamd-Queue-Id: 7342E140005
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797015103-23078
X-HE-Meta: U2FsdGVkX1+3cQhrF1hF57ZBDUfKJXGiZB4ONb+V7tUwZXSqQp+Nphhy/mAmCQKeT8hboJBjX9VYmQ/zYR0JL8JG0OlY7OxBeQdWJnfBplchKApskNx5vPpYw34ELVOOd9gp8ESHwyTgN4ga5dSEI9BbjkX68X24WWaSj1DnWw+XQygNXhh1Z1HL9m+QwkbmjF0CtsaFB0XEtwye3UCTI+c2TXyBw3GgDD0T2+sRQvXr5r0fB2nw1Ew6YbIIFMBqmjnLX87dVGuL+7hFIwddoKiLhVkuWUxN5HDgdCzyWlZUPyJx0oA/tVxgWkZwkqy9y3r4GgRL7Gqmb3q/7Bd1v/umv62KNPdwXC2jd7p+eiE7sVcBgRvOFkmYQjG2CfiAVaKsKxgZxvvbvyBtC/IOX04JaBRUZy8nLNi+m1QO0CE7C+3ddWJtWCoW7yP/ELHoUfig7iw0wBul9DgIWf20wywQmLiYmm0C1ZfaLBZzhOwHZ0oxyK4zIhx4mTVy2g3As7OYZsrSqn4ndmYqV8oo61A4aCyQQwRJXyBQhN8XDM03GY2gVWRghfvUktIcBJiWt/xmEEtPxj0LxGjqFxlaCq0JDAmTTBV+QLO/4LbX8ghUh16DD+6HpS3fM/YpsGeJ09jiKLgP+1NywEkRS6QiXoGq7G4SulxInDxUUOF39+GI8zzOIzur33tiggCpyoPLwGb7hsx8e8dn8PQ7KMI9y9D2M3wOkrPnT+/VXqMApVtCG3S7/Q5Y4JLTuNuIeXvRp5kAQ+6FDDUfwc1n1ExUNrSm3vo6I1XBC1Hb5hP0L1mqCxvbBNpBODQZWIx8nQ5N8kQm12pq080t6o25gvb42RCj0V2OpCBYsMIg9fU5Ykn6MYPUVato6oUwzBly6Sa6mqfAZvZJFYJCYMJ9354f5ucvr0lLx6nh4UGjj7GSe+KOijWNkIYIvM84WILGNjYIPdMvtGWfQsNan31nH8E
 gRFaE8c2
 Kfq9q1JGw4fFan6evtUHG7VsQMUGMv03r4bjHFCN5WAcvmcyLx9ZU4+aNx4RCHvKCW836cKnP7dGn8UTxLTfXCSvDwSliyYXUL7gJE4B2y/V/ATVcbLoOV5NzOJ8JQFbeivQj56UCJljJAz36ev+hjODORHvbX1LmaQSaRcELfLCZgKT2x21Apn2bT+PPfWyN9k1IzYd+HhR1K5uVOVGyxO2m/Eyxa542X5hCLfAOIlLCybFagd5lj/DZbFvbWUZLlDCq2mb54CZWrP5Nyhjwk09721wnOKpZ+av4CBJrWTAonrWiRRo+/ceHtC4VdU/Y11E+L4dvqJn0Qfzd+hEBYBwqiW7/jOPCo61MWsG49yF8iGYt2fnZOnEanBfjVU1/dJzrNqa+ti8nlpTft7XMW+ju5JjT2wzPQtXqmIUlZOgetmGXhyPdPf1lNyeb5fN4w7MNrPD2/fgBvRk57mvTWpW30TM4CeFFLUWzMDVkmSeTwKnMotHAK7fR7CTHd/Y4eVNJpoythV5PWy+1N3BXLnx5Flv/txbDXNgTtwtw3/sr4RcK3EfmEqNzFXoot7iK0vE1K3YSCibF6z/ECiueukCGAPMyvLoa1wOec9sZuTYzP/JJCJXRhEgzfJwL3jMby3yWvUDEgAjJzQvZ/hFc1+fIp3JcC32zbyntssBc0wPYs4E=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 08:15:48 -0800 SJ Park <sj@kernel.org> wrote:

[...]
> What is the real problem that you want to fix?  Just DAMON selftest reliance?
> Or, do you have some real issues?

Honestly, the selftest led me here.

But the blind spot also hits actions that need to find hot memory.
With vaddr migrate_hot (256b0c7faa84) in a 2-node VM, 512 MiB of hot
THP was never migrated in 40 s (DAMON saw 0/20).  With
set_flush_pgidle, all 512 MiB moved within 8 s.  paddr is likely
affected too, but I have not tested it.

Since it is a prep, only users who enable it pay the flush cost.

Thanks,
Guilherme

