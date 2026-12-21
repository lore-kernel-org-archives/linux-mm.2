Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78BCB606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 14:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=aTy25J4P
Received: by kanga.kvack.org (Postfix)
	id 790666B05B1; Mon, 21 Dec 2026 09:18:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 700056B05B2; Mon, 21 Dec 2026 09:18:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 63EA16B05B3; Mon, 21 Dec 2026 09:18:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 04B436B05B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:18:43 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 79B4041566
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:18:43 +0000 (UTC)
X-FDA: 85568196126.16.01D57A9
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	by imf16.hostedemail.com (Postfix) with ESMTP id 816E318001B
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 14:18:41 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=aTy25J4P;
	spf=pass (imf16.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.53 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797862721;
	b=UjWq5OLmvS9+EJnqzPsHNyYkUYw/gl5xX6gaxp4kfqF2aiCCHIs63thLkiCqqDnSqI3cru
	C/x0+0dzEBIsaxgZ49tjgvREuZwZbzN2kuHvEzr2t4qh9L/NXUQLiAIrr/AA2ienKg3vWF
	2HV7j1NM5vzucCYpFX8F7rgLa6fpIxI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797862721;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JzqpLaJkI23rSIJqEjB/0NXTcDW+gfLiHKiQBFLjE04=;
	b=XulSjK/81rFR9OqGeQzlJSetmwZ+lAaGulAF/hbwLxBgdO/lC+l+ouNX9M1I5ykpelzKCU
	HvVH5R0hX35U3oo3MV6sr+h80DdzSQIGF0JCyJErhQr9iHch4mpOciLSG29ye3EgOxtoBM
	SQ41soahimRu/18+Qm9/hvWwJOiR32I=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=chrisdown.name header.s=google header.b=aTy25J4P;
	spf=pass (imf16.hostedemail.com: domain of chris@chrisdown.name designates 209.85.221.53 as permitted sender) smtp.mailfrom=chris@chrisdown.name;
	dmarc=pass (policy=quarantine) header.from=chrisdown.name
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so3248668f8f.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 06:18:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797862720; x=1798467520; darn=kvack.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JzqpLaJkI23rSIJqEjB/0NXTcDW+gfLiHKiQBFLjE04=;
        b=aTy25J4PggaeNPA2r4JqtLadJEFQZchUdc15R6a+B4qkKWWCzdWs2+BhwrTj0BkfaH
         tUA5xmdp4AJY1CtXBe7RCDXwtPXD5GF8Qo20Ye6r/YWIHaxwTfwWYgnynDRJKLSPxkVx
         Z67UfTFgN1vqWMabgqzae34mykwwc2zAAwrO4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862720; x=1798467520;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JzqpLaJkI23rSIJqEjB/0NXTcDW+gfLiHKiQBFLjE04=;
        b=eh8HhwLFyp5v9/7/RFCyzeLUqyxL3AQAMq19Ze88fvQFzFks6IeTkZdwb8mA13wz4j
         NpLwzk1OXho71r/awir0zp26r0KsKEBCQhtB2VZ+fQ3m9vR9hwwtkdNT2Cb7Iy1snHMf
         i7ea0GjkmALW0yhL5CZ3k/r2/uNWd5KU1JOv9/i5KAhz0aKTanMVMmdsiMZn2xMCFOzD
         79VFDuTZ+ljrT27HyWisyPbPmvYyxglrsQqHrF9YtBnR96IyiaZ7dzxKySJICZPDKjH1
         g2uIcOOAXnmCCUebQKLXGqdo1O7W37sMl5KpjF2JaOh1l/Js4Upnf/p4I2rPe09eSCXQ
         6n7Q==
X-Forwarded-Encrypted: i=1; AL+hErGMy5wb8x36osgmtMCiPH2L7EY6I4ncMhHMM9lRfw7/XwDt88mn4WXZHa4W3KIVbmkBv4yujrXVZQ==@kvack.org
X-Gm-Message-State: AB4q+uEKu3gTCmzO+L28YQJNn50woZTKA06B0X82lc4vyR5EbYQrjRhm
	IGveX7fu9SOP97PCLzsi4UwZ+oDQPeYbIB9m7Hb3lEjb1zzI/gf0bY8Y/L+XquR9W3Y=
X-Gm-Gg: AZFdTZd6DBCX0ZD99P4Vvg4rssuP2eYyJ+ezME6BawCHEZKiycggMr7cwx1UKanqMN4
	R8l8OWW2g7O0N8HLZd67ukeYmx0+lA5ZQ1VZnaMWx1EUpijGGuJYtHDYj1ZZqafDKSKfTnuY6Ks
	AP7K0y+Ijd+peO5sQvRnOdint6UCT6xccTh8kpcQmtIxFqTo8xzms89jOm39fn/e5m3N+dg7WSF
	eLdYYEDFDsl7fY15yUQZM0G0KCo2seslchWx87vXRzMIhYO75eu7n/YKOKBTBDiYCQwR7aeNNdC
	sWYT/5DLo1lIj365yyHvjY7sinnjZ7lFZAHjKQJZ2c030wKD1/r9tCjT+KDl+9fGg+N4jt59tFb
	+QuOeQzNzTgwq57NUv4q7MVMn/xN755T7dsPsZInkqhUgLuW4hpx/5k2KLKVR4X5yT5hYWxr34Y
	JVev0gkF+9dQ6f2J4jD3UL8WVeB+AmrIV/CKIXyysLVz5gK5xpuEK1G3qfOboP46cLr+eI7KSsc
	E/dygQOYHU3k2aB1ybrBCWfRhPSw1kIM/Umr1IxSSN9DA64RLNbhyDTkP40obG1HYhLXL3kX6sh
	boLlO0KwbYkNg8VQPuVvXQ51UaXPqVJw3VrJUsFoJgfcqIP9yA46uO+vmRof3yn0p4kWEjPcAoD
	ds/xZbBLJzM0U/nNmPQFISnmNMoeygJZz2gmmg+AHw5pYgIBiXV7Sx/pkXgc8b1l2T2vUnSjMde
	52UvLu5ymt7JML6OYn1U08xw2YMoOkMirTq+5NMt5IwBL1wZLQ/RZXk0ZjKJpV1KePZzgmRrAZQ
	LccClGW
X-Received: by 2002:a5d:5c89:0:b0:492:7efe:3fc4 with SMTP id ffacd0b85a97d-4eef68e269emr10336996f8f.21.1797862719237;
        Mon, 21 Dec 2026 06:18:39 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm16449743f8f.59.2026.12.21.06.18.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:18:38 -0800 (PST)
Date: Mon, 21 Dec 2026 14:18:35 +0000
From: Chris Down <chris@chrisdown.name>
To: kernel test robot <lkp@intel.com>
Cc: "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	oe-kbuild-all@lists.linux.dev, David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Linux Memory Management List <linux-mm@kvack.org>,
	mm-commits@vger.kernel.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Subject: Re: [akpm-mm:mm-unstable 173/211] WARNING: modpost: vmlinux: section
 mismatch in reference: constrain_rate_if_locked+0x30 (section: .text) ->
 start_kernel (section: .init.text)
Message-ID: <ayk1Oy2sUyGgmZlv@chrisdown.name>
References: <20261221075710.RamxOrYX-lkp@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221075710.RamxOrYX-lkp@intel.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 816E318001B
X-Rspam-User:
X-Stat-Signature: 86znejfasrpdo4ouurxwyjhearqa7zij
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797862721-241647
X-HE-Meta: U2FsdGVkX1+buA5oqobHGkRNWgapFMuiabGo7tcU9BUTC504t3o5xujeIcHppI8gizCR86Ctmdy+BYRHMKoU05vx5zB/nRc59/UlAdBPf8wKm7OAJ9uvYMW/4/YPgAY8DVVR57BS5WaiJxAkepOH6uWv8pF2cxXYAerCa7giLxtzWP6uuLTkkFp73qYWIr0vvUrQSSAT/WI6urq1RrHpqx5Z9llPiTuSYlKS4qtQFynjPXNwotcZEUPQTZB4JkU8t8K2upzOnRSQF83277qAejYnnWbYd7eFkH3suc2q3Ft3hmIQgM0d/Ug23Vq3fn7qsqQVQ5/GJw4KBi3cxPUSxauQu8HDosNLWs0Z1T7RmoMGSzN9pZj8R8K5tdhgEVhvp5Lmk18XTb+X1G4FaW02CaV5zAgVejWpzHIzzf/DWhUtRuQNFmnjM4MBhlUalqnAsbVMf8E+RWb7f5yPr7lDZCa8bectFHbeJW2QcjdtjR4ixiCT+zxMaNzC4GY94YwCrhrTsWnsmgKPYHyVpNQhmCJEootOiMUplXN9R5wmeVktr+A+j9oXnpDUG+tSqVdqLG25hxNNVyktOht4SwlLPncQLrmVV7iYMgz4JLo6QCqv5YGOcM3I9N6suzttcGlXgxj7DjFbVVFVXJEF76x9FSDMczo220byM0oACewIw5ZvD9zozzncA/DzByE2qYg3qJTNkfaxbGwL8gPCM2Q5SEsfns+c6V4NQhlrvfZj7SaYCvgFZBfuCtYEnW1pNyFF8OM+niS0qx/Rf+Yk+Q4PjV1XbBOFmbCFuJzFEPg0YHsBtHD8BJ3E5KaoLVuqzbiBmVeSoBR0OBWJVvBQspm8N3Wof8hBCO9JKmmYiqMsKrHSc2ffkzZLFCv3kWXK3AfkuB2b1OG977NpyJSHBQGgZrFq2h9pAchuyzjXMbX/xqGEdt9Qjofg+c7/wKjNbgYFtgDXV1LLEZGoUQQXUX+
 QrDRkyxa
 4kjl3Nbk0L87uLRdYJp7MdaT6WHseiFdvlZtQrR5u1i6P197Qs7kEvSEFR0F5d5y+Lpp0R/9o89P0Zi6+Ux3guaKd0XR8+ar0Z0P/4fkHMC0Z4gzyOmLfZhDtyQwzCIHV+XIvVuIxp1pbTVhOvy6zLoj9rPXBCL+YIRw7xexLqRoPqr8B5jp9E3VgwRXkmqfHa4QIOsNzMMwBbGJMZhCQDs7JKqjcz7udQdweOjabn4PsmXVS1HWseoK5fBDYhw6dJwmwbKtSmMdr4JiYGh9ttY2WIXqfiUhHQf0rHZKpT1BHdP4Krz3C/vBSyp/N8ixFrRhFgWpO/5Y9WpyzZ+Md6sfiHi8eqOOeibOwswsSo95QDTFdDm42GpLtGYYHKVog7iCUFgBdvZZn7P5AhBett5M4+WC3HZ5ez4LLFJkCn0GUS+Vfdi85JlPJVcgYHzwrXDEoOjJ4OEasTKliuy3I0+v4FK3+cXKNB81ZrfTBe5hTuA/gqFFezu8meeoFaFmSvqZgYxI0/pfMiGTPHpfv2QwHEmSD/SqeeYU1nHf+bOdI7Vv88366AS7k9Ov0O7oeZ/22JWhowozrlTHYHDo/RtZyWg3WUWIULxwryB/G/yQc8rk9+zOcluareXX/VyfZxKsQQI26Yq5e0BmBjFHUxXwn9iqDCod0N2DQ515T1P+VklapkjDQ62OZCsjUeyq52FyrCe2QbTptPZgdVoOaloHEqNejej98jZ4dyD+vqbg/0yytgf3UC1QkTXjA5ze93sqtuWNYPFyBNl+cx1sOh5XnJe9Xe6I80aOqNDj0N6+0FmTXD72SSPLlz9/G5lmxSpaktImu9ikxEc7i+DacpOcpPA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To save anyone else looking, this is the same 32-bit LoongArch randconfig
business as the reports Andrew looked at last week [0].

Andrew's workaround in e7ef501f86dc ("LoongArch: avoid ELF32 relocation
overflow in debug builds") [1] is in mm-nonmm-unstable but not in
mm-unstable, hence this.

(Also, -fno-merge-debug-strings only removes the .debug_str labels. In the
x86 assembly for a few files I spot chekced those were a fifth to a half of
the local labels needing a relocation, so I wonder if a larger config may
still go over.)

Chris

[0]: https://lore.kernel.org/r/20261215175413.ae14a4603e9e36f62eae2265@linux-foundation.org
[1]: https://lore.kernel.org/r/91ea80ca73e64519bf037c036390d4e1.1@linux-foundation.org

